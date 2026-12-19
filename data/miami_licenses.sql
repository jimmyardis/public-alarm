BEGIN;
WITH pages(page,locator) AS (VALUES
 (1,'Directory key, fields 4 and 5. Incorporates submissions through January 1.'),
 (55,'Belle Glade, WSWN AM and FM. Separate programming.'),
 (56,'Coral Gables, WRHC and WVCG.'),
 (57,'Fort Lauderdale, WFTL.'),
 (59,'Jacksonville, WJXR FM.'),
 (61,'Miami, WAQI, WCMQ, WINZ, WIOD, WOCN, WQAM, WQBA and WSUA.'),
 (62,'WMBM and WKAT listings.'),
 (66,'South Miami, WNWS. Use operating frequency, excluding the construction permit.'))
INSERT INTO census_source(id,title,url,published,retrieved,locator,source_type)
SELECT 'yb'||page,'Broadcasting/Cablecasting Yearbook 1988',
 'https://www.worldradiohistory.com/Archive-BC-YB/1988/B-Radio-1988-YB.pdf#page='||page,
 '1988','2026-12-19','B-'||page||'. '||locator,'trade' FROM pages;
INSERT INTO census_source(id,title,url,published,retrieved,locator,source_type) VALUES
('yb64','Broadcasting/Cablecasting Yearbook 1988','https://www.worldradiohistory.com/Archive-BC-YB/1988/1988-BC-YB.pdf#page=148','1988','2026-12-19','Pompano Beach, WRBD and WWNN. Full volume.','trade'),
('yb-cross','Broadcasting/Cablecasting Yearbook 1988','https://www.worldradiohistory.com/Archive-BC-YB/1988/1988-BC-YB.pdf#page=79','1988','2026-12-19','A-61, Florida crossownership, Miami entries. Same publication as the station listings.','trade'),
('yb-alt','Broadcasting/Cablecasting Yearbook 1988','https://www.worldradiohistory.com/Archive-BC-YB/1988/1988-BC-YB.pdf#page=145','1988','2026-12-19','Full volume B-61, alternate indexed rendering of WIOD and WINZ.','trade'),
('fl-p07800','Florida Division of Corporations, event history P07800','https://search.sunbiz.org/Inquiry/CorporationSearch/EventHistory?CurrentPage=0&InquiryType=EntityName&ListNameOrder=WINZIGPM+P090000509630&SearchNameOrder=WIOD+P078002&SearchTerm=WINZIG+P&aggregateId=forp-p07800-ae4d9cf1-f69f-4215-8081-e4254b25c3f7&entityId=P07800&inquiryDirectionType=CurrentList',NULL,'2026-12-19','Name amendments filed in 1986 and 1996. Corporate name evidence only.','regulator');

-- Preserve source roles. Group ownership is recorded at the outlet level.
CREATE TEMP TABLE yearbook (
    call TEXT PRIMARY KEY, khz INTEGER, holder TEXT, holder_label TEXT, page TEXT, parent TEXT
);
INSERT INTO yearbook VALUES
('WAQI',710,'mambisa','Mambisa Broadcasting Corp.','yb61',NULL),
('WCMQ',1210,'sbs-fl','Spanish Broadcasting System of Florida Inc.','yb61','sbs-group'),
('WINZ',940,'gannett-pub','Gannett Publishing Co.','yb61','guy-gannett'),
('WIOD',610,'wiod-corp','WIOD corporate licensee (name disputed)','yb-alt','cox'),
('WKAT',1360,'howard-bc','Howard Broadcasting Corp.','yb62',NULL),
('WMBM',1490,'margolis','Margolis Broadcasting Co. Ltd.','yb62',NULL),
('WNWS',790,'jeff-pilot','Jefferson-Pilot Communications','yb66',NULL),
('WOCN',1450,'minority-bc','Minority Broadcasting','yb61',NULL),
('WQAM',560,'sunshine','Sunshine Wireless Co. Inc.','yb61','sunshine'),
('WQBA',1140,'susq-radio','Susquehanna Radio Corp.','yb61','susq-bc'),
('WRBD',1470,'sunao','Sunao Broadcasting Co.','yb64',NULL),
('WRHC',1550,'radio-centro','Radio-centro Broadcasting Co.','yb56',NULL),
('WSUA',1260,'sr-assoc','S.R. Associates Inc.','yb61',NULL),
('WVCG',1080,'hg-dade','H & G Communications of Dade County Inc.','yb56','hg-group'),
('WFTL',1400,'king-bc','King Broadcasting Co.','yb57',NULL),
('WWNN',980,'777-com','777 Communications Ltd.','yb64',NULL);
INSERT INTO media_entity SELECT holder,holder_label,'organization',NULL,page FROM yearbook;
INSERT INTO media_entity VALUES
('sbs-group','Spanish Broadcasting Systems Inc.','organization',NULL,'yb61'),
('guy-gannett','Guy Gannett Broadcasting Services Inc.','organization',NULL,'yb-cross'),
('susq-bc','Susquehanna Broadcasting Co.','organization',NULL,'yb61'),
('hg-group','H & G Communications Inc.','organization',NULL,'yb56'),
('post-newsweek','Post-Newsweek Stations Inc.','organization',NULL,'yb-cross'),
('wjxr-inc','WJXR Inc.','organization',NULL,'yb59'),
('labelle-bc','La Belle Broadcasting Inc.','organization',NULL,'fl-yb88');
INSERT INTO media_link
SELECT 'lic-'||call,lower(call),'license_held_by',holder,1988,1988,
 CASE WHEN call='WIOD' THEN 'disputed' ELSE 'documented' END,page,
 CASE WHEN call='WIOD' THEN 'Full-volume index reads WIOD/WAIA Inc. The section index reads WIOD/WIAI Inc. Florida P07800 reports a name amendment in 1986. Verify against the station license.'
 ELSE 'Yearbook licensee field. A listing does not establish ultimate control.' END
FROM yearbook;
INSERT INTO media_link
SELECT 'group-'||call,lower(call),'owned_by',parent,1988,1988,'documented',
 CASE WHEN call IN ('WIOD','WINZ') THEN 'yb-cross' ELSE page END,
 CASE WHEN holder=parent THEN 'Yearbook identifies the licensee itself as a group owner.'
 ELSE 'Yearbook group ownership. Intermediate entities may be omitted.' END
FROM yearbook WHERE parent IS NOT NULL;
INSERT INTO license_review
SELECT 'mia-am88',call,call,'AM',khz,'lic-'||call,
 CASE WHEN parent IS NOT NULL THEN 'group-'||call END,'yb1',
 CASE WHEN call='WIOD' THEN 'fl-p07800' END FROM yearbook;
DROP TABLE yearbook;
INSERT INTO media_link VALUES
('group-wplg','wplg','owned_by','post-newsweek',1988,1988,'documented','yb-cross','Florida crossownership listing.'),
('lic-WJXR','wjxr','license_held_by','wjxr-inc',1988,1988,'documented','yb59','Jacksonville listing for the Macclenny station.'),
('lic-WVHG','la-belle-fm','license_held_by','labelle-bc',1988,1988,'documented','fl-yb88','Yearbook observation under WVHG. No inference after the call change.');
INSERT INTO license_review VALUES
('fl-fm88','WJXR','WJXR','FM',92100,'lic-WJXR',NULL,'yb1',NULL),
('fl-fm88','WVHG','WVHG','FM',92100,'lic-WVHG',NULL,'yb1',NULL);

INSERT INTO media_entity VALUES
('radio-abc-i','ABC/I radio','network','radio','yb61'),
('radio-abc-e','ABC/E radio','network','radio','yb66'),
('radio-cbs','CBS radio','network','radio','yb61'),
('radio-nbc','NBC radio','network','radio','yb61'),
('radio-mbs','MBS radio','network','radio','yb62'),
('radio-black','Natl Black radio','network','radio','yb62'),
('radio-sheridan','Sheridan radio','network','radio','yb64');
WITH networks(station,network,src) AS (VALUES
 ('wiod','abc-i','yb61'),('wnws','abc-e','yb66'),('wwnn','abc-e','yb64'),
 ('winz','cbs','yb61'),('wqam','nbc','yb61'),('wkat','mbs','yb62'),
 ('wmbm','black','yb62'),('wrbd','black','yb64'),('wrbd','sheridan','yb64'),
 ('la-belle-fm','nbc','fl-yb88'),('wqhl-fm','abc-i','fl-yb88'),('wswn-fm','mbs','yb55'))
INSERT INTO media_link
SELECT 'net-'||station||'-'||network,station,'affiliated_with','radio-'||network,1988,1988,
 'documented',src,'Yearbook network listing. Specific program carriage remains unknown.' FROM networks;
WITH suppliers(station,wire,src) AS (VALUES ('wnws','ap','yb66'),('wftl','ap','yb57'),('winz','upi','yb61'))
INSERT INTO media_link
SELECT 'supply-'||station,station,'supplied_by',wire,1988,1988,'documented',src,
 'Listed news service. No individual story or reuse established.' FROM suppliers;
COMMIT;
