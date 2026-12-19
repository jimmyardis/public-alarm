import sqlite3
import unittest

from pipelines import census


class CensusTest(unittest.TestCase):
    def setUp(self):
        self.db = sqlite3.connect(":memory:")
        self.addCleanup(self.db.close)
        census.load(self.db)

    def test_license_totals_have_no_resolution_rate(self):
        self.assertEqual(self.db.execute("""
            SELECT expected, resolution_share FROM census_coverage
            WHERE design='aggregate' ORDER BY expected
        """).fetchall(), [(564+553+229+124, None), (4987+4392+1440, None)])

    def test_unknowns_survive_unresolved_roster(self):
        self.assertEqual(self.db.execute("""
            SELECT listed, matched, distinct_entities FROM census_coverage WHERE id='san93'
        """).fetchone(), (4, 0, 0))
        self.assertEqual(self.db.execute("""
            SELECT complete, partial, negative, unknown FROM census_stages
            WHERE frame_id='san93' AND stage='review'
        """).fetchone(), (0, 0, 0, 4))
        self.assertEqual(self.db.execute("""
            SELECT partial, unknown FROM census_stages
            WHERE frame_id='dc72' AND stage='access'
        """).fetchone(), (1, 1))

    def test_duplicate_outlet_cannot_inflate_panel(self):
        self.db.execute("UPDATE census_member SET entity_id='wtvj' WHERE entry_key='WCIX'")
        with self.assertRaisesRegex(ValueError, 'duplicate outlet'):
            census.validate(self.db)

    def test_undated_identity_cannot_fill_historical_gap(self):
        self.db.execute("UPDATE census_frame SET snapshot='1987-08-15' WHERE id='mia88'")
        with self.assertRaisesRegex(ValueError, 'no dated identity'):
            census.validate(self.db)

    def test_geography_loops_rejected(self):
        self.db.execute("UPDATE census_place SET parent_id='san' WHERE id='us'")
        with self.assertRaisesRegex(ValueError, 'cycle'):
            census.validate(self.db)

    def test_excess_entries_rejected(self):
        self.db.execute("UPDATE census_frame SET expected=3 WHERE id='san93'")
        with self.assertRaisesRegex(ValueError, 'invalid roster size'):
            census.validate(self.db)

    def test_owner_and_affiliate_are_distinct(self):
        links = self.db.execute("""
            SELECT relation, object_id FROM media_link
            WHERE subject_id='wtvj' AND first_year=1988 ORDER BY relation
        """).fetchall()
        self.assertEqual(links, [('affiliated_with','cbs'),('owned_by','nbc')])
        self.assertEqual(self.db.execute("""
            SELECT count(*) FROM media_link
            WHERE first_year=1989 AND status='documented' AND subject_id='wsvn'
        """).fetchone()[0], 0)

    def test_two_sided_station_reconciliation(self):
        counts = dict(self.db.execute("""
            SELECT result, count(*) FROM station_crosswalk
            WHERE id='miami-1988' GROUP BY result
        """))
        self.assertEqual(counts, {'agreement': 6, 'primary only': 3, 'comparison only': 2})
        self.db.execute("UPDATE station_listing SET channel=11 WHERE entry_key='WPLG-TV'")
        self.assertEqual(self.db.execute("""
            SELECT result FROM station_crosswalk WHERE id='miami-1988' AND primary_entry='WPLG'
        """).fetchone()[0], 'channel conflict')
        self.db.execute("DELETE FROM station_listing WHERE entry_key='WPLG-TV'")
        with self.assertRaisesRegex(ValueError, 'Incomplete'):
            census.validate(self.db)

    def test_directory_continuity_does_not_imply_same_network(self):
        self.assertEqual(self.db.execute("""
            SELECT primary_description, comparison_description, result
            FROM station_crosswalk WHERE id='team-1988-1989' AND primary_entry='WTVJ-TV'
        """).fetchone(), ('CBS', 'NBC', 'agreement'))
        self.assertEqual(self.db.execute("""
            SELECT comparison_entry FROM station_crosswalk
            WHERE id='team-1988-1989' AND result='comparison only'
        """).fetchall(), [('WPBF-TV',)])

    def test_directory_counting_units(self):
        for year in ('88','89'):
            self.assertEqual(self.db.execute('''
                SELECT count(DISTINCT row_no),count(*),count(entity_id) FROM directory_item i
                JOIN census_member m USING(frame_id,entry_key) WHERE i.source_id=?
            ''', ('press'+year,)).fetchone(), (9,11,10))
            self.assertEqual(self.db.execute('''
                SELECT count(*),sum(frequency_khz=1140 AND descriptor LIKE '%Spanish%')
                FROM directory_item WHERE source_id=?
            ''', ('radio'+year,)).fetchone(), (5,1))
        self.db.execute("DELETE FROM directory_item WHERE entry_key='Sun-Sentinel'")
        with self.assertRaisesRegex(ValueError, 'inconsistent directory'):
            census.validate(self.db)

    def test_stale_label_never_creates_an_outlet(self):
        self.assertEqual(self.db.execute('''
            SELECT count(*) FROM media_presence WHERE outlet_id='timespb' AND last_year>=1988
        ''').fetchone()[0], 0)
        self.db.execute('''UPDATE census_member SET resolution='matched',entity_id='timespb'
                           WHERE entry_key='Evening Times' ''')
        with self.assertRaisesRegex(ValueError, 'matched after closure'):
            census.validate(self.db)

    def test_ancestor_match_cannot_flow_downward(self):
        self.db.execute("UPDATE census_frame SET place_id='ftl' WHERE id='newspaper88'")
        with self.assertRaisesRegex(ValueError, 'no dated identity'):
            census.validate(self.db)

    def test_radio_crosswalk_preserves_conflicts(self):
        for panel,total in [('am-1988',16),('am-1989',15)]:
            counts = dict(self.db.execute('''
                SELECT result,count(*) FROM station_crosswalk WHERE id=? GROUP BY result
            ''', (panel,)))
            self.assertEqual(counts, {'agreement':5,'primary only':total-5})
        self.assertEqual(self.db.execute('''
            SELECT primary_khz,comparison_khz,primary_channel,comparison_id,result
            FROM station_crosswalk WHERE id='am-change' AND primary_entry='WVCG'
        ''').fetchone(), (1080,1060,None,None,'frequency conflict'))
        self.assertEqual(self.db.execute('''
            SELECT count(*) FROM station_crosswalk WHERE id='am-change' AND result='agreement'
        ''').fetchone()[0], 14)

    def test_comparison_requires_compatible_media(self):
        self.db.execute("UPDATE roster_comparison SET primary_frame='fl-team88' WHERE id='am-1988'")
        with self.assertRaisesRegex(ValueError, 'ambiguous'):
            census.validate(self.db)

    def test_network_units(self):
        self.assertEqual(self.db.execute("""
            SELECT * FROM distribution_counts ORDER BY panel
        """).fetchall(), [('net88',79,75,28,28,6,6), ('net89',79,75,29,30,6,6)])
        self.assertEqual(self.db.execute("""
            SELECT band,frequency_khz,places FROM distribution_signals
            WHERE panel='net89' AND call_sign='WSWN' ORDER BY band
        """).fetchall(), [('AM',900,2), ('FM',93500,2)])
        self.assertEqual(dict(self.db.execute("""
            SELECT finding,count(*) FROM distribution_changes GROUP BY finding
        """)), {'same':62,'changed':12,'1988 only':1,'1989 only':1})
        self.assertEqual(self.db.execute("""
            SELECT places,entity_id FROM distribution_signals WHERE call_sign='WIOD'
        """).fetchall(), [(6,'wiod'),(6,'wiod')])

    def test_distribution_pages_are_complete(self):
        self.db.execute("DELETE FROM distribution_listing WHERE page=331 AND line_no=7")
        with self.assertRaisesRegex(ValueError, 'incomplete distribution'):
            census.validate(self.db)

    def test_directory_match_has_to_be_contemporaneous(self):
        self.db.execute("UPDATE distribution_match SET frame_id='mia-am88' WHERE panel='net89' AND call_sign='WIOD'")
        with self.assertRaisesRegex(ValueError, 'unsubstantiated distribution'):
            census.validate(self.db)

    def test_call_alone_cannot_merge_different_bands(self):
        self.assertEqual(self.db.execute('''
            SELECT band,entity_id FROM distribution_signals
            WHERE panel='net89' AND call_sign='WSWN' ORDER BY band
        ''').fetchall(), [('AM','wswn-am'),('FM','wswn-fm')])
        self.db.execute('''UPDATE distribution_match SET frame_id='fl-fm89'
                           WHERE call_sign='WSWN' AND band='AM' ''')
        with self.assertRaisesRegex(ValueError, 'unsubstantiated distribution'):
            census.validate(self.db)

    def test_retired_call_keeps_its_original_label(self):
        self.assertEqual(self.db.execute('''
            SELECT panel,entity_id FROM distribution_signals WHERE call_sign='WVHG' ORDER BY panel
        ''').fetchall(), [('net88','la-belle-fm'),('net89',None)])
        self.db.execute('''INSERT INTO distribution_match VALUES
            ('net89','WVHG','FM',92100,'fl-fm89','WKZY','Same frequency')''')
        with self.assertRaisesRegex(ValueError, 'invalid distribution dispute'):
            census.validate(self.db)

    def test_frequency_cannot_use_mhz_in_khz_field(self):
        self.db.execute("UPDATE radio_reference SET frequency_khz=92 WHERE entry_key='WKZY'")
        with self.assertRaisesRegex(ValueError, 'invalid radio reference'):
            census.validate(self.db)

    def test_license_review_does_not_impute_a_group_owner(self):
        self.assertEqual(self.db.execute('''
            SELECT finding,count(*),count(group_owner) FROM license_audit
            WHERE frame_id='mia-am88' GROUP BY finding ORDER BY finding
        ''').fetchall(), [('disputed',1,1),('listed',15,5)])
        self.assertEqual(self.db.execute('''
            SELECT licensee,group_owner,contrary_source FROM license_audit WHERE entry_key='WIOD'
        ''').fetchone(), ('wiod-corp','cox','fl-p07800'))
        self.assertEqual(self.db.execute('''
            SELECT count(*) FROM license_audit WHERE frame_id='fl-fm88' AND finding='unchecked'
        ''').fetchone()[0], 3)

    def test_license_reference_requires_matching_band_and_holder(self):
        self.db.execute("UPDATE license_review SET observed_band='AM' WHERE entry_key='WJXR'")
        with self.assertRaisesRegex(ValueError, 'invalid license review'):
            census.validate(self.db)
        self.db.execute("UPDATE license_review SET observed_band='FM' WHERE entry_key='WJXR'")
        self.db.execute("UPDATE license_review SET license_link='lic-WQAM' WHERE entry_key='WQBA'")
        with self.assertRaisesRegex(ValueError, 'invalid license review'):
            census.validate(self.db)

    def test_ownership_cycle_requires_shared_observation_year(self):
        self.db.execute('''INSERT INTO media_link VALUES
            ('reverse','ge','owned_by','nbc',1989,1989,'documented','oct','test')''')
        census.validate(self.db)
        self.db.execute("UPDATE media_link SET first_year=1988 WHERE id='reverse'")
        with self.assertRaisesRegex(ValueError, 'ownership cycle'):
            census.validate(self.db)

    def test_wire_service_is_separate_from_license_holder(self):
        self.assertEqual(self.db.execute('''
            SELECT subject_id FROM media_link WHERE relation='supplied_by' AND object_id='ap'
            ORDER BY subject_id
        ''').fetchall(), [('wftl',),('wnws',)])
        self.db.execute("UPDATE media_link SET relation='license_held_by' WHERE object_id='ap'")
        with self.assertRaisesRegex(ValueError, 'invalid license holder'):
            census.validate(self.db)
