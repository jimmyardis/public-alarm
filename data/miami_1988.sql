BEGIN;
INSERT INTO census_source(id,title,url,published,retrieved,locator,source_type) VALUES
('fact88','Television Factbook, 1988 edition','https://www.worldradiohistory.com/Archive-TV-Digest/Factbook-80%27s/1988-TV-Factbook/TV-Factbook-1988-Index.pdf#page=33','1988','2026-12-19','Television Market Rankings, Miami row, rank 14. Household ranks use 1986-87 Arbitron data.','trade'),
('dolphins88','Miami Dolphins Media Guide, 1988','https://library.sfo2.cdn.digitaloceanspaces.com/publications/football/yearbooks/FMIADMG-1988-miami-dolphins-media-guide.pdf#page=158','1988','2026-12-19','Covering the Dolphins, printed page 311, Television Stations, all eight entries.','listing');
INSERT INTO media_entity VALUES
('abc-net','ABC','network','television','dolphins88'),
('wbfs','WBFS-TV','outlet','television','fact88'),('wdzl','WDZL','outlet','television','fact88'),
('whft','WHFT','outlet','television','fact88'),('wltv','WLTV','outlet','television','fact88'),
('wplg','WPLG','outlet','television','fact88'),('wscv','WSCV','outlet','television','fact88');
INSERT INTO census_frame VALUES
('mia-fact88','Miami commercial TV directory','mia','1988','television','outlet','roster',9,
 'All nine commercial stations in the Miami row of the 1988 edition. The directory gives no exact observation day here. Public TV is outside this list.','fact88'),
('fl-team88','Dolphins television contacts','fl','1988','television','channel_label','roster',8,
 'All eight television entries in the team guide. Includes two Palm Beach contacts outside the Miami comparison. Other Florida stations are outside the guide.','dolphins88');
INSERT INTO census_member VALUES
('mia-fact88','WBFS-TV','wbfs','matched','fact88'),('mia-fact88','WCIX','wcix','matched','fact88'),
('mia-fact88','WDZL','wdzl','matched','fact88'),('mia-fact88','WHFT','whft','matched','fact88'),
('mia-fact88','WLTV','wltv','matched','fact88'),('mia-fact88','WPLG','wplg','matched','fact88'),
('mia-fact88','WSCV','wscv','matched','fact88'),('mia-fact88','WSVN','wsvn','matched','fact88'),
('mia-fact88','WTVJ','wtvj','matched','fact88'),
('fl-team88','WTVJ-TV','wtvj','matched','dolphins88'),('fl-team88','WSVN-TV','wsvn','matched','dolphins88'),
('fl-team88','WPLG-TV','wplg','matched','dolphins88'),('fl-team88','WCIX-TV','wcix','matched','dolphins88'),
('fl-team88','WLTV-TV','wltv','matched','dolphins88'),('fl-team88','WSCV-TV','wscv','matched','dolphins88'),
('fl-team88','WPTV-TV',NULL,'unresolved','dolphins88'),('fl-team88','WPEC-TV',NULL,'unresolved','dolphins88');
INSERT INTO station_listing VALUES
('mia-fact88','WBFS-TV',33,NULL),('mia-fact88','WCIX',6,NULL),('mia-fact88','WDZL',39,NULL),
('mia-fact88','WHFT',45,NULL),('mia-fact88','WLTV',23,NULL),('mia-fact88','WPLG',10,NULL),
('mia-fact88','WSCV',51,NULL),('mia-fact88','WSVN',7,NULL),('mia-fact88','WTVJ',4,NULL),
('fl-team88','WTVJ-TV',4,'CBS'),('fl-team88','WSVN-TV',7,'NBC'),('fl-team88','WPLG-TV',10,'ABC'),
('fl-team88','WCIX-TV',6,'Independent'),('fl-team88','WLTV-TV',23,'Spanish'),('fl-team88','WSCV-TV',51,'Spanish'),
('fl-team88','WPTV-TV',5,'NBC, Palm Beach'),('fl-team88','WPEC-TV',12,'ABC, West Palm Beach');
INSERT INTO media_presence
SELECT entity_id,'mia','listed_in_market',1988,1988,'fact88','documented'
FROM census_member WHERE frame_id='mia-fact88' AND entity_id NOT IN ('wtvj','wcix','wsvn');
INSERT INTO media_identity
SELECT 'fact88-' || entity_id,entity_id,'directory call sign',entry_key,1988,1988,'fact88'
FROM census_member WHERE frame_id='mia-fact88';
INSERT INTO media_link VALUES
('wplg-88','wplg','affiliated_with','abc-net',1988,1988,'documented','dolphins88','Listed as ABC on channel 10.');
INSERT INTO roster_comparison VALUES
('miami-1988','mia-fact88','fl-team88',
 'The team guide covers sports contacts and includes Palm Beach stations. Differences reflect list scope and may also reflect omissions. The sources have different publishers, but shared upstream material remains possible.');
COMMIT;
