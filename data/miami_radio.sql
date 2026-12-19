BEGIN;
INSERT INTO census_source(id,title,url,published,retrieved,locator,source_type) VALUES
('am88','American Radio, Winter 1988','https://www.worldradiohistory.com/Archive-Duncan-American-Radio/Duncan-1988-Winter.pdf#page=59','1988','2026-12-19','Miami AM Stations block, WAQI through WWNN. Indexed text, page image pending.','trade'),
('am89','American Radio, Winter 1989','https://www.worldradiohistory.com/Archive-Duncan-American-Radio/Duncan-1989-Winter.pdf#page=58','1989','2026-12-19','Miami AM Stations block, WAQI through WWNN. Indexed text, page image pending.','trade'),
('am89-summer','American Radio, Summer 1989','https://www.worldradiohistory.com/Archive-Duncan-American-Radio/Duncan-1989-Summer.pdf#page=61','1989','2026-12-19','Miami Other Rated Stations, WVCG, Coral Gables, 1080. Indexed text.','trade');
INSERT INTO directory_section VALUES ('am88','AM Stations',16),('am89','AM Stations',15);
INSERT INTO census_frame VALUES
('mia-am88','Miami AM directory','mia','1988','radio','outlet','roster',16,
 'Winter supplement, AM Stations block only. Excludes the separate ratings tables, FM and any unlisted AM outlets.','am88'),
('mia-am89','Miami AM directory','mia','1989','radio','outlet','roster',15,
 'Winter supplement, same block. The separate ratings table includes additional names. A missing listing cannot date a closure.','am89');
-- Each table is independently transcribed in order. Codes are source descriptions.
CREATE TEMP TABLE winter (
    year INTEGER, row_no INTEGER, call TEXT, khz INTEGER, format_label TEXT,
    PRIMARY KEY(year,row_no), UNIQUE(year,call)
);
INSERT INTO winter VALUES
(1988,1,'WAQI',710,'Spanish news/talk'),
(1988,2,'WCMQ',1210,'Spanish MOR'),
(1988,3,'WINZ',940,'News/talk'),
(1988,4,'WIOD',610,'Talk'),
(1988,5,'WKAT',1360,'Oldies'),
(1988,6,'WMBM',1490,'Gospel'),
(1988,7,'WNWS',790,'Talk/news'),
(1988,8,'WOCN',1450,'Spanish news/talk'),
(1988,9,'WQAM',560,'Country'),
(1988,10,'WQBA',1140,'Spanish news/talk'),
(1988,11,'WRBD',1470,'Black'),
(1988,12,'WRHC',1550,'Spanish news/talk'),
(1988,13,'WSUA',1260,'Spanish AC'),
(1988,14,'WVCG',1080,'Religion'),
(1988,15,'WFTL',1400,'Nostalgia'),
(1988,16,'WWNN',980,'Talk'),
(1989,1,'WAQI',710,'News/talk (first word unclear)'),
(1989,2,'WCMQ',1210,'Hispanic MOR'),
(1989,3,'WINZ',940,'News/talk'),
(1989,4,'WIOD',610,'Talk'),
(1989,5,'WFTL',1400,'Nostalgia'),
(1989,6,'WKAT',1360,'Ethnic/barter'),
(1989,7,'WMBM',1490,'Gospel'),
(1989,8,'WNWS',790,'Talk/news'),
(1989,9,'WOCN',1450,'Hispanic'),
(1989,10,'WQAM',560,'Country'),
(1989,11,'WQBA',1140,'Hispanic'),
(1989,12,'WRHC',1550,'Hispanic'),
(1989,13,'WSUA',1260,'Hispanic'),
(1989,14,'WVCG',1060,'Unclear'),
(1989,15,'WWNN',980,'Talk');

INSERT INTO media_entity
SELECT lower(call),call,'outlet','radio','am88' FROM winter
WHERE year=1988 AND NOT EXISTS (SELECT 1 FROM media_entity WHERE id=lower(call));
INSERT INTO census_member
SELECT 'mia-am'||substr(year,3),call,
       CASE WHEN year=1989 AND call='WVCG' THEN NULL ELSE lower(call) END,
       CASE WHEN year=1989 AND call='WVCG' THEN 'disputed' ELSE 'matched' END,
       'am'||substr(year,3)
FROM winter;
INSERT INTO directory_item
SELECT 'am'||substr(year,3),row_no,1,'mia-am'||substr(year,3),call,format_label,khz FROM winter;
INSERT INTO directory_dispute VALUES
('mia-am89','WVCG','wvcg','am89-summer','Winter text reads 1060. Summer lists 1080, consistent with winter 1988. Check for OCR error before resolving.');
INSERT INTO media_identity
SELECT m.source_id||'-'||m.entity_id,m.entity_id,'call sign',m.entry_key,w.year,w.year,m.source_id
FROM census_member m JOIN winter w ON m.entry_key=w.call AND m.frame_id='mia-am'||substr(w.year,3)
WHERE m.resolution='matched';
INSERT INTO media_presence
SELECT entity_id,'mia','listed_in_market',first_year,last_year,source_id,'documented' FROM media_identity
WHERE source_id IN ('am88','am89');
DROP TABLE winter;
INSERT INTO roster_comparison VALUES
('am-1988','mia-am88','radio88','Five team entries match. The remaining eleven include gospel and Spanish news/talk listings. The directory covers a broader range of formats.'),
('am-1989','mia-am89','radio89','The same five team entries recur. An unresolved WVCG frequency remains in the directory denominator.'),
('am-change','mia-am88','mia-am89','Successive winter editions. WRBD disappears from this block. WVCG requires inspection of the scan. A changed format label can reflect editorial coding.');
COMMIT;
