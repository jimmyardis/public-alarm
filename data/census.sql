BEGIN;
INSERT INTO census_source(id,title,url,published,retrieved,locator,source_type) VALUES
('star','Library of Congress, Evening Star','https://www.loc.gov/item/sn83045462/',NULL,'2026-12-18','Dates, notes and history of the 1972 merger','catalog'),
('news','Library of Congress, Washington Daily News','https://www.loc.gov/item/sn82016181/',NULL,'2026-12-18','Dates and succeeding titles','catalog'),
('aug','Broadcasting, CBS purchases WCIX','https://www.worldradiohistory.com/Archive-All-BC/Broadcasting-Magazine/BC-1988/BC-1988-08-15.pdf#page=65','1988-08-15','2026-12-18','Page 65, current Miami affiliations and sale agreement','trade'),
('oct','Broadcasting, Miami affiliation agreements','https://www.worldradiohistory.com/Archive-All-BC/Broadcasting-Magazine/BC-1988/BC-1988-10-17.pdf#page=31','1988-10-17','2026-12-18','Page 31, WSVN signs with Fox and January plans','trade'),
('retro','1989 South Florida television affiliation switch','https://en.wikipedia.org/wiki/1989_South_Florida_television_affiliation_switch',NULL,'2026-12-18','Miami rows of the before and after table. Secondary lead.','retrospective'),
('fcc','FCC broadcast station totals','https://docs.fcc.gov/public/attachments/DOC-301965A1.pdf','1991-01-07','2026-12-18','Page 1, radio and television totals as of December 31, 1990','regulator'),
('guide','Island Reporter, Sanibel','https://www.digifind-it.com/sanibel/DATA/newspapers/IslandReporter/1993/1993-07-02.pdf#page=37','1993-07-02','2026-12-18','Page 9C, morning and afternoon rows for the pilot talk shows','listing');
INSERT INTO census_place VALUES
('us','United States','national',NULL),
('fl','Florida','state','us'),('dc','District of Columbia','state','us'),
('wash','Washington, D.C.','local','dc'),('mia','Miami / Fort Lauderdale','metro','fl'),
('san','Sanibel','local','fl');
INSERT INTO media_entity VALUES
('star','Evening Star','outlet','newspaper','star'),
('daily','Washington Daily News','outlet','newspaper','news'),
('merged','Washington Star lineage after merger','outlet','newspaper','star'),
('wtvj','WTVJ','outlet','television','aug'),
('wcix','WCIX','outlet','television','aug'),
('wsvn','WSVN','outlet','television','aug'),
('nbc','NBC','network','television','aug'),
('cbs','CBS','network','television','aug'),
('fox','Fox','network','television','aug'),
('ge','General Electric','organization',NULL,'oct');
INSERT INTO media_identity VALUES
('star-lccn','star','LCCN','sn83045462',1854,1972,'star'),
('daily-lccn','daily','LCCN','sn82016181',1921,1972,'news'),
('merged-lccn','merged','LCCN','sn83045463',1972,1973,'star'),
('star-title','star','title','Evening Star',1854,1972,'star'),
('daily-title','daily','title','Washington Daily News',1921,1972,'news'),
('merged-title','merged','title','The Evening Star and the Washington Daily News',1972,1973,'news'),
('starnews-title','merged','title','Washington Star-News',1973,1975,'star'),
('washstar-title','merged','title','Washington Star',1975,1981,'star');
INSERT INTO media_presence VALUES
('star','wash','published_in',1854,1972,'star','documented'),
('daily','wash','published_in',1921,1972,'news','documented'),
('merged','wash','published_in',1972,1981,'star','documented');
INSERT INTO media_presence
SELECT id,'mia','serves',1988,1988,'aug','documented' FROM media_entity WHERE id IN ('wtvj','wcix','wsvn');
INSERT INTO media_presence
SELECT id,'mia','serves',1989,1989,'retro','provisional' FROM media_entity WHERE id IN ('wtvj','wcix','wsvn');
INSERT INTO media_identity
SELECT e.id || '-call-' || first_year, outlet_id, 'call sign', label, first_year,last_year,p.source_id
FROM media_presence p JOIN media_entity e ON p.outlet_id=e.id WHERE medium='television';
INSERT INTO media_link VALUES
('star-merger','star','merged_into','merged',1972,1972,'documented','star','Merger recorded in the title history.'),
('daily-merger','daily','merged_into','merged',1972,1972,'documented','news','Both predecessor records point to the same successor.'),
('tvj-88','wtvj','affiliated_with','cbs',1988,1988,'documented','aug','August observation before the switch.'),
('cix-88','wcix','affiliated_with','fox',1988,1988,'documented','aug','Reported as an independent carrying Fox.'),
('svn-88','wsvn','affiliated_with','nbc',1988,1988,'documented','aug','August observation before the switch.'),
('tvj-owner','wtvj','owned_by','nbc',1988,1988,'documented','aug','Completed purchase reported. Licensee unverified.'),
('nbc-parent','nbc','owned_by','ge',1988,1988,'documented','oct','NBC parent identified in trade reporting.'),
('cix-sale','wcix','owned_by','cbs',1988,1988,'announced','aug','Purchase agreement. Closing date unverified.');
WITH changes(outlet,network) AS (VALUES ('wtvj','nbc'),('wsvn','fox'),('wcix','cbs'))
INSERT INTO media_link
SELECT outlet || '-plan',outlet,'affiliated_with',network,1989,1989,'announced','oct','Prospective agreement reported in October 1988.'
FROM changes UNION ALL
SELECT outlet || '-later',outlet,'affiliated_with',network,1989,1989,'provisional','retro','Retrospective account. Seek a post-switch record.'
FROM changes;
INSERT INTO census_frame VALUES
('us-tv90','Commercial and educational television','us','1990-12-31','television','license','aggregate',1470,'UHF and VHF commercial and educational stations. The FCC separately counts low-power television, translators and boosters.','fcc'),
('us-radio90','AM, FM and educational FM','us','1990-12-31','radio','license','aggregate',10819,'Licensed AM, FM and educational FM stations. Translators and boosters excluded.','fcc'),
('mia88','Miami affiliation study','mia','1988-08-15','television','outlet','purposive',3,'Three stations selected for the CBS, NBC and Fox realignment. Other local stations fall outside this panel.','aug'),
('san93','Sanibel guide crosswalk','san','1993-07-02','television','channel_label','purposive',4,'Distinct labels for the six pilot talk shows in the daytime grid. Seven listings share four labels.','guide'),
('dc72','Washington newspaper merger','wash','1972-07-12','newspaper','title','purposive',2,'Two predecessor titles in the merger. Date anchors the final Evening Star issue.','star');
INSERT INTO census_member VALUES
('mia88','WTVJ','wtvj','matched','aug'),('mia88','WCIX','wcix','matched','aug'),('mia88','WSVN','wsvn','matched','aug'),
('dc72','sn83045462','star','matched','star'),('dc72','sn82016181','daily','matched','news'),
('san93','2 NBC',NULL,'unresolved','guide'),('san93','5 CBS',NULL,'unresolved','guide'),
('san93','7 ABC',NULL,'unresolved','guide'),('san93','9 WGN',NULL,'unresolved','guide');
INSERT INTO census_audit VALUES
('dc72','sn83045462','survival','partial','star','Digitized issues survive. Completeness of the run remains unknown.'),
('dc72','sn83045462','access','partial','star','Catalog documents digital access to selected issues.');
COMMIT;
