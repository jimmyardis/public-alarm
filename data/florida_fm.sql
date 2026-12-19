BEGIN;
INSERT INTO census_source(id,title,url,published,retrieved,locator,source_type) VALUES
('fm88','FM Atlas, 11th edition','https://www.worldradiohistory.com/Archive-FM-Atlas/FM-Atlas-11-1988.pdf#page=33','1988','2026-12-19','Florida map. Belle Glade, La Belle, Live Oak, Macclenny and Venice. Indexed map labels.','trade'),
('fm89','FM Atlas, 12th edition','https://www.worldradiohistory.com/Archive-FM-Atlas/FM-Atlas-12-1989.pdf#page=33','1989','2026-12-19','Florida map. Belle Glade, La Belle, Live Oak and Macclenny. Indexed map labels.','trade'),
('venice89','FM Atlas, 12th edition','https://www.worldradiohistory.com/Archive-FM-Atlas/FM-Atlas-12-1989.pdf#page=100','1989','2026-12-19','Florida directory, Venice row, WCTQ.','trade'),
('belle89','Directory of Religious Broadcasting, 1989','https://www.worldradiohistory.com/Archive-All-BC/NRB-Religious-Broadcasting/80s/Directory-of-Religious-Broadcasting-1989.pdf#page=32','1989','2026-12-19','Florida, WSWN 900 AM, Belle Glade.','trade'),
('labelle-change','Popular Communications, December 1988','https://www.worldradiohistory.com/Archive-Popular-Communications/80s/Popular-Communications-1988-12.pdf#page=60','1988-12','2026-12-19','Broadcast Topix, Call Letter Changes, La Belle. Publication month only.','trade'),
('belle-change','Pulse, August 11, 1989','https://www.worldradiohistory.com/Archive-Radio-Ink/1989/Pulse-1989-08-11.pdf#page=27','1989-08-11','2026-12-19','Call Letter Changes, Belle Glade FM and correction concerning 900 AM. Report date only.','trade'),
('fl-yb88','Broadcasting/Cablecasting Yearbook 1988','https://www.worldradiohistory.com/Archive-BC-YB/1988/B-Radio-1988-YB.pdf#page=60','1988','2026-12-19','B-60, La Belle WVHG, Live Oak WQHL and Macclenny WJXR.','trade');
INSERT INTO census_place VALUES
('belle-glade','Belle Glade','local','fl'),('la-belle','La Belle','local','fl'),
('venice-fl','Venice, Florida','local','fl'),('live-oak','Live Oak','local','fl'),
('macclenny','Macclenny','local','fl');
INSERT INTO media_entity VALUES
('wswn-fm','Belle Glade 93.5 FM','outlet','radio','fm88'),
('wswn-am','WSWN AM','outlet','radio','belle89'),
('la-belle-fm','La Belle 92.1 FM','outlet','radio','fm88'),
('wctq','WCTQ','outlet','radio','fm88'),('wqhl-fm','WQHL FM','outlet','radio','fm88'),
('wjxr','WJXR','outlet','radio','fm88');
INSERT INTO census_frame VALUES
('fl-fm88','Florida FM identity checks','fl','1988','radio','outlet','purposive',5,
 'Five targeted directory lookups for calls in the network table. Map labels identify listed localities.','fm88'),
('fl-fm89','Florida FM identity checks','fl','1989','radio','outlet','purposive',5,
 'Repeat the five locality and frequency lookups. The La Belle call has changed. The Venice entry comes from the directory.','fm89'),
('belle-am89','Belle Glade AM check','fl','1989','radio','outlet','purposive',1,
 'Check the additional AM frequency under WSWN separately from the FM station.','belle89');
INSERT INTO census_member VALUES
('fl-fm88','WSWN','wswn-fm','matched','fm88'),
('fl-fm88','WVHG','la-belle-fm','matched','fm88'),
('fl-fm88','WQHL','wqhl-fm','matched','fm88'),
('fl-fm88','WJXR','wjxr','matched','fm88'),
('fl-fm88','WCTQ','wctq','matched','fm88'),
('fl-fm89','WSWN','wswn-fm','matched','fm89'),
('fl-fm89','WKZY','la-belle-fm','matched','fm89'),
('fl-fm89','WQHL','wqhl-fm','matched','fm89'),
('fl-fm89','WJXR','wjxr','matched','fm89'),
('fl-fm89','WCTQ','wctq','matched','venice89'),
('belle-am89','WSWN','wswn-am','matched','belle89');
INSERT INTO radio_reference VALUES
('fl-fm88','WSWN','FM',93500,'belle-glade'),
('fl-fm88','WVHG','FM',92100,'la-belle'),
('fl-fm88','WQHL','FM',98100,'live-oak'),
('fl-fm88','WJXR','FM',92100,'macclenny'),
('fl-fm88','WCTQ','FM',92100,'venice-fl'),
('fl-fm89','WSWN','FM',93500,'belle-glade'),
('fl-fm89','WKZY','FM',92100,'la-belle'),
('fl-fm89','WQHL','FM',98100,'live-oak'),
('fl-fm89','WJXR','FM',92100,'macclenny'),
('fl-fm89','WCTQ','FM',92100,'venice-fl'),
('belle-am89','WSWN','AM',900,'belle-glade');
INSERT INTO media_presence
SELECT m.entity_id,r.place_id,'listed_in',CAST(f.snapshot AS INTEGER),CAST(f.snapshot AS INTEGER),m.source_id,'documented'
FROM radio_reference r JOIN census_member m USING(frame_id,entry_key) JOIN census_frame f ON f.id=m.frame_id;
INSERT INTO media_presence VALUES ('wjxr','macclenny','licensed_to',1988,1988,'fl-yb88','documented');
INSERT INTO media_identity
SELECT r.frame_id||'-'||m.entity_id,m.entity_id,'call sign ('||r.band||')',m.entry_key,
       CAST(f.snapshot AS INTEGER),CAST(f.snapshot AS INTEGER),m.source_id
FROM radio_reference r JOIN census_member m USING(frame_id,entry_key) JOIN census_frame f ON f.id=m.frame_id;
INSERT INTO media_identity VALUES
('labelle-rename','la-belle-fm','new call reported (FM)','WKZY',1988,1988,'labelle-change'),
('belle-rename','wswn-fm','new call reported (FM)','WBGF',1989,1989,'belle-change');
INSERT INTO distribution_match VALUES
('net88','WSWN','FM',93500,'fl-fm88','WSWN','Belle Glade FM label matches.'),
('net88','WVHG','FM',92100,'fl-fm88','WVHG','La Belle label before the reported call change.'),
('net88','WQHL','FM',98100,'fl-fm88','WQHL','Live Oak FM label matches.'),
('net88','WJXR','FM',92100,'fl-fm88','WJXR','Macclenny FM label matches.'),
('net88','WCTQ','FM',92100,'fl-fm88','WCTQ','Venice FM label matches.'),
('net89','WSWN','FM',93500,'fl-fm89','WSWN','Belle Glade FM label matches within the year. Pulse later reports WBGF.'),
('net89','WQHL','FM',98100,'fl-fm89','WQHL','Live Oak FM label matches.'),
('net89','WJXR','FM',92100,'fl-fm89','WJXR','Macclenny FM label matches.'),
('net89','WCTQ','FM',92100,'fl-fm89','WCTQ','Venice matches by call and frequency. Advertised places changed.'),
('net89','WSWN','AM',900,'belle-am89','WSWN','Belle Glade AM frequency verified independently of FM.');
INSERT INTO distribution_dispute VALUES
('net89','WVHG','FM',92100,'la-belle-fm','labelle-change','A December 1988 call-change report and the 1989 atlas identify WKZY. The team still lists WVHG for Arcadia. Its separate WKZY 1430 AM listing for La Belle needs verification.'),
('net89','WKZY','AM',1430,'la-belle-fm','fm89','The atlas lists WKZY at 92.1 FM in La Belle. That evidence cannot substantiate the guide AM listing. A second AM identity is still possible.');
COMMIT;
