BEGIN;
INSERT INTO census_source(id,title,url,published,retrieved,locator,source_type) VALUES
('dolphins89','Miami Dolphins Media Guide, 1989','https://library.sfo2.cdn.digitaloceanspaces.com/publications/football/yearbooks/FMIADMG-1989-miami-dolphins-media-guide.pdf#page=170','1989','2026-12-19','Printed page 334, Television Stations, all nine rows.','listing'),
('fact88-calls','Television Factbook, 1988 call sign index','https://www.worldradiohistory.com/Archive-TV-Digest/Factbook-80%27s/1988-TV-Factbook/TV-Factbook-1988-Index.pdf','1988','2026-12-19','Alphabetical call sign index, WPEC and WPTV. Cities and channels only.','trade'),
('bc-jan89','Broadcasting, Miami ratings after the switch','https://www.worldradiohistory.com/Archive-All-BC/Broadcasting-Magazine/BC-1989/BC-1989-01-16.pdf#page=118','1989-01-16','2026-12-19','WSVN news article, prime time and early fringe comparisons.','trade');
INSERT INTO census_place VALUES ('palm','Palm Beach','local','fl'),('west-palm','West Palm Beach','local','fl'),
('pbg','Palm Beach Gardens','local','fl'),('hialeah','Hialeah','local','fl'),('hollywood-fl','Hollywood, Florida','local','fl');
INSERT INTO media_entity VALUES
('wptv','WPTV','outlet','television','fact88-calls'),
('wpec','WPEC','outlet','television','fact88-calls'),
('wpbf','WPBF','outlet','television','dolphins89');
UPDATE census_member SET entity_id=lower(substr(entry_key,1,4)),resolution='matched'
WHERE frame_id='fl-team88' AND entry_key IN ('WPTV-TV','WPEC-TV');
INSERT INTO census_frame VALUES
('fl-team89','Dolphins television contacts, 1989','fl','1989','television','channel_label','roster',9,
 'Every television station listed in the 1989 team guide. This contact list includes Palm Beach area entries.','dolphins89');
INSERT INTO census_member VALUES
('fl-team89','WTVJ-TV','wtvj','matched','dolphins89'),('fl-team89','WCIX-TV','wcix','matched','dolphins89'),
('fl-team89','WPLG-TV','wplg','matched','dolphins89'),('fl-team89','WSVN-TV','wsvn','matched','dolphins89'),
('fl-team89','WLTV-TV','wltv','matched','dolphins89'),('fl-team89','WSCV-TV','wscv','matched','dolphins89'),
('fl-team89','WPTV-TV','wptv','matched','dolphins89'),('fl-team89','WPEC-TV','wpec','matched','dolphins89'),
('fl-team89','WPBF-TV','wpbf','matched','dolphins89');
INSERT INTO station_listing VALUES
('fl-team89','WTVJ-TV',4,'NBC'),('fl-team89','WCIX-TV',6,'CBS'),('fl-team89','WPLG-TV',10,'ABC'),
('fl-team89','WSVN-TV',7,'Independent'),('fl-team89','WLTV-TV',23,'Spanish'),('fl-team89','WSCV-TV',51,'Spanish'),
('fl-team89','WPTV-TV',5,'NBC, Palm Beach'),('fl-team89','WPEC-TV',12,'CBS, West Palm Beach'),
('fl-team89','WPBF-TV',25,'ABC, Palm Beach Gardens');
INSERT INTO roster_comparison VALUES
('team-1988-1989','fl-team88','fl-team89',
 'Compare successive editions from one publisher. A new listing shows a change in the guide. The date a station began broadcasting needs separate evidence.');
INSERT INTO media_identity
SELECT frame_id || '-' || entity_id,entity_id,'guide call sign',entry_key,
       CAST(substr(snapshot,1,4) AS INTEGER),CAST(substr(snapshot,1,4) AS INTEGER),m.source_id
FROM census_member m JOIN census_frame f ON f.id=m.frame_id WHERE m.frame_id IN ('fl-team88','fl-team89');

-- A contact address indicates directory geography only.
INSERT INTO media_presence VALUES
('wptv','palm','listed_in',1988,1988,'dolphins88','documented'),
('wpec','west-palm','listed_in',1988,1988,'dolphins88','documented'),
('wscv','hollywood-fl','listed_in',1988,1988,'dolphins88','documented'),
('wptv','palm','listed_in',1989,1989,'dolphins89','documented'),
('wpec','west-palm','listed_in',1989,1989,'dolphins89','documented'),
('wpbf','pbg','listed_in',1989,1989,'dolphins89','documented'),
('wscv','hialeah','listed_in',1989,1989,'dolphins89','documented'),
('wltv','mia','listed_in',1989,1989,'dolphins89','documented');
INSERT INTO media_presence
SELECT id,'mia','serves',1989,1989,'bc-jan89','documented'
FROM media_entity WHERE id IN ('wtvj','wcix','wsvn','wplg');
INSERT INTO media_link VALUES
('wtvj-89-nbc','wtvj','affiliated_with','nbc',1989,1989,'documented','bc-jan89','January ratings report identifies the NBC affiliate. The team guide concurs.'),
('wcix-89-cbs','wcix','affiliated_with','cbs',1989,1989,'documented','bc-jan89','Post-switch CBS affiliation and evening news carriage. The team guide concurs.'),
('wplg-89-abc','wplg','affiliated_with','abc-net',1989,1989,'documented','bc-jan89','ABC affiliation continued through the realignment.'),
('wpec-88-abc','wpec','affiliated_with','abc-net',1988,1988,'documented','dolphins88','Program network listed in the guide.'),
('wpec-89-cbs','wpec','affiliated_with','cbs',1989,1989,'documented','dolphins89','Program network listed in the guide.'),
('wptv-88','wptv','affiliated_with','nbc',1988,1988,'documented','dolphins88','Program network listed in the guide.'),
('wptv-89','wptv','affiliated_with','nbc',1989,1989,'documented','dolphins89','Program network listed in the guide.'),
('wpbf-89','wpbf','affiliated_with','abc-net',1989,1989,'documented','dolphins89','First appearance in this pair of guides.');
COMMIT;
