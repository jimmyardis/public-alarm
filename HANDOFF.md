# Start with the historical media census

The census is the first priority. Read research/census.md before bulk collection. Run python -m unittest discover -s tests, python -m pipelines.build_database and python -m pipelines.export_site. Open census.html. The source and schema are data/census.sql and ontology/census.sql. Use python -m pipelines.census for portable JSON.

The Miami commercial comparison and two post-switch affiliations are verified within their stated scope. Next check radio and print identities against independent sources and resolve Sanibel labels using cable-system evidence. Establish outlet-to-content links and audit identity errors before expanding collection. Campaign rhetoric remains deferred.

## Earlier research phase

## Reproduce the current build

Use branch autonomous-research-phase-1. From the checkout run the following commands with Python 3.12 or newer.

```sh
python -m unittest discover -s tests
python -m pipelines.build_database
```

Open index.html for the local registry. After editing the data, regenerate the static assets with `python -m pipelines.export_site` before rerunning tests. The current database is runs/atlas.sqlite. The archived v0.3 snapshot in data/alarm.sqlite has a smaller schema.

## Current evidence

- Broadcast archive. One NBC special, two NewsHour transcripts reviewed in part, three unlocated NewsHour dates and seven recurring daytime listings from Sanibel. See sample_coverage and the separate schedule_listing table. Verify the original NBC tape before upgrading the Rivera attribution from the contemporary review.
- Missing children. Compare the five uses of 50,000 in claim and provenance against the 13 estimates in benchmark. The HHS calculation cited by Senator Pell remains unlocated.
- Youth crime. Query forecast_review for Fox's conditional projections and outcome for the arrest-event comparison. See youth-crime.html for the 1976 to 2005 series. Person counts, arrests and gang activity are distinct measures.
- Newspaper audit. The January 1918 inventory reproduced from 135 cached responses. October yielded 105 represented scans across 26 dates. Run python -m pipelines.star_panel 10 to reproduce October from the local cache. Full newspaper coverage is unknown. See BLOCKERS.md for the failed date filter and research/ for issue controls.

## Next priorities

1. Check the historical scan inventory against dated issue manifests, including editions and page images. Audit the OCR matches against full-page scans before expanding the series. The filtered American Stories collector accepts multiple months, for example `python -m pipelines.star_panel 2 3 --export`. It resumes from runs/star-1918 and writes only metadata to research/. Inspect failures.jsonl after transient failures.
2. Pursue dated talk-show listings, starting with the Sanibel guide and its local outlets. Preserve unknown dates and distinguish repeat airings. Locate the NBC recording and verify the reported claim with a timestamp and speaker attribution.
3. Verify the Y2K sources and pair readiness measurements with documented disruptions and remedial actions. Record public opinion only where a poll provides question wording, dates and population.

The original directive and evaluation rubric are in the sibling codex-public-alarm-handoff folder. Use RESEARCH_LOG.md and DECISIONS.md for the source trail and assumptions.

December 19 census checkpoint. The first bounded 1988 reconciliation is in data/miami_1988.sql. Run python -m pipelines.census to inspect station_crosswalk. Validate station identities against dated local records, test the two Palm Beach contacts against their own market, and verify the post-switch affiliations. Retain the frozen original lists.

Florida update. Inspect data/florida_1989.sql and SELECT * FROM reported_slots. Verify WSVN Fox carriage using dated program listings. Independently check Palm Beach rank 54 from the 1988 Factbook before enumerating its roster. The local Dolphins guide scans are cached under runs/team88.pdf and runs/team89.pdf and excluded from Git.

The two Florida press and radio snapshots are in data/florida_contacts.sql. Join directory_item to census_member on (frame_id, entry_key), group by source_id and row_no to reconstruct contacts, and read directory_dispute before using matched counts. Check WQBA and other frequencies independently. Preserve repeated stale labels.

December 19 radio update. Rebuild the site, then run python -m pipelines.check_census_ui with Playwright and Edge for desktop and phone checks. Inspect data/miami_radio.sql. Check the original winter 1989 scan for WVCG before resolving its frequency. Confirm the American Radio owner and network legend before converting codes into relationships. Next separate the Dolphins distribution table from station addresses.

December 19 distribution panel. Open census.html#distribution and try WSWN. In runs/atlas.sqlite inspect distribution_counts, distribution_changes and distribution_signals. Raw transcriptions are in data/dolphins_distribution.csv. Check FM identities against the 1988 FM Atlas and AM entries against contemporary market or station directories. Preserve unverified labels and add reviewed matches only. The current identity bridge accepts AM directory records. Extend that evidence model before linking FM. Next revisit source-backed ownership and syndicated programming, then the case-study backlog.

December 19 FM checks supersede the AM-only note. Open census.html#distribution and search Arcadia, La Belle and Moore Haven. Inspect data/florida_fm.sql and the radio_evidence view. The new radio_reference table records targeted, dated lookups separately from full directory sections. Next check station ownership and affiliation roles in the 1988 Broadcasting/Cablecasting Yearbook. The Jacksonville Broadcasters Association Florida station database is a possible lead for independent identity histories.

December 19 licensing cycle. Open census.html#ownership. Run SELECT * FROM license_audit ORDER BY frame_id, entry_key. All 16 Miami AM contacts in the winter block have yearbook reviews. The FM audit is partial. Check WIOD against a license record from 1988, and avoid interpreting corporate registration as license proof. Use python -m pipelines.check_census_ui to verify the AP and Cox filters. Next prioritize tracing syndicated talk shows, dated carriage and verification of original broadcasts in the directive.

July 1993 panel. Open broadcasts.html#sanibel. Run python -m pipelines.build_database then python -m pipelines.sanibel to verify cached scans. Add --download on a fresh checkout to retrieve missing scans. The scans are excluded from Git. Query guide_coverage, guide_observations and syndication_sources separately. Keep the four original channel labels unresolved until a dated lineup identifies the stations. Next seek episode-level evidence for the flagship talk shows or dated local carriage of the 1988 NBC special.

Oprah collection. Open oprah.html. Run python -m pipelines.oprah_feed --refresh to compare live Acast metadata with the frozen selection. Without --refresh the command expects the original local runs/oprah.xml. The offline build needs only data/oprah_snapshot.json and data/oprah_labels.csv. Look for contemporary newspaper corroboration of June 27, 1989 handgun discussion or October 17, 1988 mind and body discussion. Preserve references separately from confirmed air dates. Next pursue large-scale dated records from the American Archive of Public Broadcasting or Vanderbilt.

December 19 NewsHour checkpoint. Open newshour.html and query nh_index, nh_hit and nh_violations. The OAI harvest launched at 07:55 UTC with python -u -m pipelines.aapb --pages 1500 --minutes 245. Check the original command handle before restarting. It writes ignored runs/aapb pages with per-response hash, processing version, selected fields and opaque next token. Replay using aapb.read(path, token) in page order from token None. Next reconcile the 1988 dates across OAI and the indexed set, especially September 30, October 3 and October 27. Preserve OAI dateCreated separately from broadcast.air_date. Never retrieve protected transcripts via this API.

December 19 calendar update. The shipped snapshot is a verified 90-page prefix of the ongoing OAI harvest. Open nh_calendar.html. Run python -m pipelines.nh_panel --pages 90 to regenerate runs/nh_mods.json from cached receipts. Before extending, compare archive IDs, date collisions and versions with data/nh_mods.json. The live command launched at 07:55 UTC remains independent of the offline build. Refresh the snapshot after collection progresses and rerun the full suite. Additional directive work can proceed while the harvest runs. The three pilot gaps remain open.

December 19 · Open y2k.html or query poll_series and case_timeline in runs/atlas.sqlite. The Y2K study has no measured media volume yet. Continue with a matched danger design and source validation while the independent AAPB harvest runs. Edge checks now launch a fresh browser per width and wait for downloaded JSON.

December 19 · la-trauma.html compares accidental poisoning and crash deaths from a single published TV study. See case-studies/la-trauma.md for replication. Verify the next OAI prefix with python -m pipelines.nh_panel --pages 180 and inspect any newly discovered date conflicts before updating the shipped subset. Collector session 13855 was live at 180 pages.
