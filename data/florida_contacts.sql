BEGIN;
INSERT INTO census_place VALUES
('ftl','Fort Lauderdale','local','mia'),('boca','Boca Raton','local','fl'),('ftm','Fort Myers','local','fl');
INSERT INTO census_source(id,title,url,published,retrieved,locator,source_type)
SELECT 'press88',title,url,published,retrieved,'Printed page 310, News Organizations. Top-level labels only.',source_type FROM census_source WHERE id='dolphins88'
UNION ALL SELECT 'press89',title,replace(url,'#page=170','#page=169'),published,retrieved,'Printed page 333, News Organizations. Top-level labels only.',source_type FROM census_source WHERE id='dolphins89'
UNION ALL SELECT 'radio88',title,url,published,retrieved,'Printed page 311, Flagship Radio Stations and Radio Stations.',source_type FROM census_source WHERE id='dolphins88'
UNION ALL SELECT 'radio89',title,url,published,retrieved,'Printed page 334, Flagship Radio Stations and Radio Stations.',source_type FROM census_source WHERE id='dolphins89';
INSERT INTO census_source(id,title,url,published,retrieved,locator,source_type) VALUES
('times-end','Florida Newspaper History Chronology, 1783-2001','https://pure.lib.usf.edu/ws/portalfiles/portal/40722274/Florida%20Newspaper%20History%20Chronology%201783-2001.pdf#page=86',NULL,'2026-12-19','Printed page 85, Palm Beach County, September 25, 1987.','retrospective'),
('pb-history','Palm Beach County History Online, Communication','https://www.pbchistoryonline.org/page/communication',NULL,'2026-12-19','Newspapers, 1987 merger and editions of The Palm Beach Post.','retrospective'),
('news-end','Museum of Miami, From the Archives','https://museumofmiami.org/exhibition/from-the-archives/','2017','2026-12-19','Miami News Collection, cessation date and disposition of assets.','retrospective'),
('ftl-cat','Library of Congress, Fort Lauderdale News','https://www.loc.gov/item/sn82005116/',NULL,'2026-12-19','Title, dates, weekend variants, LCCN.','catalog'),
('sun-cat','Library of Congress, Sun-Sentinel','https://www.loc.gov/item/sn82005117/',NULL,'2026-12-19','Title, dates and LCCN.','catalog');
INSERT INTO directory_section VALUES
('press88','News Organizations',9),('press89','News Organizations',9),
('radio88','Flagship Radio Stations + Radio Stations',5),('radio89','Flagship Radio Stations + Radio Stations',5);
INSERT INTO census_frame VALUES
('radio88','Radio contacts','fl','1988','radio','outlet','roster',5,'Two flagship and three additional radio contacts. Excludes the separate game distribution list. Frequencies are AM in kHz.','radio88'),
('newspaper88','Newspaper labels','fl','1988','newspaper','title','roster',8,'Eight top-level daily press labels on six lines. Shared contact rows may include two titles. Embedded edition mentions and writer affiliations are outside this count.','press88'),
('wire88','Wire services','fl','1988','wire','service','roster',2,'Two services listed separately. No client relationships inferred.','press88'),
('other88','Specialty weekly','fl','1988','other','title','roster',1,'Dolphin Digest is labeled weekly. Publication format needs independent verification.','press88'),
('radio89','Radio contacts','fl','1989','radio','outlet','roster',5,'Two flagship and three additional radio contacts. Excludes the separate game distribution list. Frequencies are AM in kHz.','radio89'),
('newspaper89','Newspaper labels','fl','1989','newspaper','title','roster',8,'Eight top-level daily press labels on six lines. Shared contact rows may include two titles. Embedded edition mentions and writer affiliations are outside this count.','press89'),
('wire89','Wire services','fl','1989','wire','service','roster',2,'Two services listed separately. No client relationships inferred.','press89'),
('other89','Specialty weekly','fl','1989','other','title','roster',1,'Dolphin Digest is labeled weekly. Publication format needs independent verification.','press89');
INSERT INTO media_entity VALUES
('herald','Miami Herald','outlet','newspaper','press88'),
('mianews','Miami News','outlet','newspaper','press88'),
('ftnews','Fort Lauderdale News','outlet','newspaper','press88'),
('sentinel','Sun-Sentinel','outlet','newspaper','press88'),
('postpb','Palm Beach Post','outlet','newspaper','press88'),
('timespb','Evening Times','outlet','newspaper','times-end'),
('tattler','Hollywood Sun-Tattler','outlet','newspaper','press88'),
('ap','Associated Press','wire','wire','press88'),
('upi','United Press International','wire','wire','press88'),
('bocanews','Boca Raton News','outlet','newspaper','press88'),
('digest','Dolphin Digest','outlet','other','press88'),
('wiod','WIOD','outlet','radio','radio88'),
('wqba','WQBA','outlet','radio','radio88'),
('wqam','WQAM','outlet','radio','radio88'),
('wnws','WNWS','outlet','radio','radio88'),
('winz','WINZ','outlet','radio','radio88'),
('ftpress','Fort Myers News Press','outlet','newspaper','press89');
INSERT INTO census_member VALUES
('newspaper88','Miami Herald','herald','matched','press88'),
('newspaper88','Miami News','mianews','matched','press88'),
('newspaper88','Fort Lauderdale News','ftnews','matched','press88'),
('newspaper88','Sun-Sentinel','sentinel','matched','press88'),
('newspaper88','Palm Beach Post','postpb','matched','press88'),
('newspaper88','Evening Times',NULL,'disputed','press88'),
('newspaper88','Hollywood Sun-Tattler','tattler','matched','press88'),
('wire88','Associated Press','ap','matched','press88'),
('wire88','United Press International','upi','matched','press88'),
('newspaper88','Boca Raton News','bocanews','matched','press88'),
('other88','Dolphin Digest','digest','matched','press88'),
('radio88','WIOD','wiod','matched','radio88'),
('radio88','WQBA','wqba','matched','radio88'),
('radio88','WQAM','wqam','matched','radio88'),
('radio88','WNWS','wnws','matched','radio88'),
('radio88','WINZ','winz','matched','radio88'),
('newspaper89','Miami Herald','herald','matched','press89'),
('newspaper89','Fort Lauderdale News','ftnews','matched','press89'),
('newspaper89','Sun-Sentinel','sentinel','matched','press89'),
('newspaper89','Palm Beach Post','postpb','matched','press89'),
('newspaper89','Evening Times',NULL,'disputed','press89'),
('newspaper89','Fort Myers News Press','ftpress','matched','press89'),
('newspaper89','The Sun-Tattler','tattler','matched','press89'),
('wire89','Associated Press','ap','matched','press89'),
('wire89','United Press International','upi','matched','press89'),
('newspaper89','Boca Raton News','bocanews','matched','press89'),
('other89','Dolphin Digest','digest','matched','press89'),
('radio89','WIOD','wiod','matched','radio89'),
('radio89','WQBA','wqba','matched','radio89'),
('radio89','WQAM','wqam','matched','radio89'),
('radio89','WNWS','wnws','matched','radio89'),
('radio89','WINZ','winz','matched','radio89');
INSERT INTO directory_item VALUES
('press88',1,1,'newspaper88','Miami Herald','AM',NULL),
('press88',2,1,'newspaper88','Miami News','PM',NULL),
('press88',3,1,'newspaper88','Fort Lauderdale News','PM',NULL),
('press88',3,2,'newspaper88','Sun-Sentinel','AM',NULL),
('press88',4,1,'newspaper88','Palm Beach Post','AM',NULL),
('press88',4,2,'newspaper88','Evening Times','PM',NULL),
('press88',5,1,'newspaper88','Hollywood Sun-Tattler','AM',NULL),
('press88',6,1,'wire88','Associated Press',NULL,NULL),
('press88',7,1,'wire88','United Press International',NULL,NULL),
('press88',8,1,'newspaper88','Boca Raton News','AM',NULL),
('press88',9,1,'other88','Dolphin Digest','Weekly',NULL),
('radio88',1,1,'radio88','WIOD','Flagship',610),
('radio88',2,1,'radio88','WQBA','Flagship, Spanish',1140),
('radio88',3,1,'radio88','WQAM','Radio Stations',560),
('radio88',4,1,'radio88','WNWS','Radio Stations',790),
('radio88',5,1,'radio88','WINZ','Radio Stations',940),
('press89',1,1,'newspaper89','Miami Herald','AM',NULL),
('press89',2,1,'newspaper89','Fort Lauderdale News','PM',NULL),
('press89',2,2,'newspaper89','Sun-Sentinel','AM',NULL),
('press89',3,1,'newspaper89','Palm Beach Post','AM',NULL),
('press89',3,2,'newspaper89','Evening Times','PM',NULL),
('press89',4,1,'newspaper89','Fort Myers News Press','AM',NULL),
('press89',5,1,'newspaper89','The Sun-Tattler','AM',NULL),
('press89',6,1,'wire89','Associated Press',NULL,NULL),
('press89',7,1,'wire89','United Press International',NULL,NULL),
('press89',8,1,'newspaper89','Boca Raton News','AM',NULL),
('press89',9,1,'other89','Dolphin Digest','Weekly',NULL),
('radio89',1,1,'radio89','WIOD','Flagship',610),
('radio89',2,1,'radio89','WQBA','Flagship, Spanish',1140),
('radio89',3,1,'radio89','WQAM','Radio Stations',560),
('radio89',4,1,'radio89','WNWS','Radio Stations',790),
('radio89',5,1,'radio89','WINZ','Radio Stations',940);
INSERT INTO media_presence VALUES
('herald','fl','listed_in',1988,1988,'press88','documented'),
('mianews','fl','listed_in',1988,1988,'press88','documented'),
('ftnews','ftl','listed_in',1988,1988,'press88','documented'),
('sentinel','ftl','listed_in',1988,1988,'press88','documented'),
('postpb','west-palm','listed_in',1988,1988,'press88','documented'),
('tattler','hollywood-fl','listed_in',1988,1988,'press88','documented'),
('bocanews','boca','listed_in',1988,1988,'press88','documented'),
('digest','fl','listed_in',1988,1988,'press88','documented'),
('wiod','fl','listed_in',1988,1988,'radio88','documented'),
('wqba','fl','listed_in',1988,1988,'radio88','documented'),
('wqam','hollywood-fl','listed_in',1988,1988,'radio88','documented'),
('wnws','fl','listed_in',1988,1988,'radio88','documented'),
('winz','fl','listed_in',1988,1988,'radio88','documented'),
('herald','fl','listed_in',1989,1989,'press89','documented'),
('ftnews','ftl','listed_in',1989,1989,'press89','documented'),
('sentinel','ftl','listed_in',1989,1989,'press89','documented'),
('postpb','west-palm','listed_in',1989,1989,'press89','documented'),
('ftpress','ftm','listed_in',1989,1989,'press89','documented'),
('tattler','hollywood-fl','listed_in',1989,1989,'press89','documented'),
('bocanews','boca','listed_in',1989,1989,'press89','documented'),
('digest','fl','listed_in',1989,1989,'press89','documented'),
('wiod','fl','listed_in',1989,1989,'radio89','documented'),
('wqba','fl','listed_in',1989,1989,'radio89','documented'),
('wqam','hollywood-fl','listed_in',1989,1989,'radio89','documented'),
('wnws','fl','listed_in',1989,1989,'radio89','documented'),
('winz','fl','listed_in',1989,1989,'radio89','documented');
INSERT INTO media_identity VALUES
('herald-88','herald','title','Miami Herald',1988,1988,'press88'),
('mianews-88','mianews','title','Miami News',1988,1988,'press88'),
('ftnews-88','ftnews','title','Fort Lauderdale News',1988,1988,'press88'),
('sentinel-88','sentinel','title','Sun-Sentinel',1988,1988,'press88'),
('postpb-88','postpb','title','Palm Beach Post',1988,1988,'press88'),
('tattler-88','tattler','title','Hollywood Sun-Tattler',1988,1988,'press88'),
('ap-88','ap','service name','Associated Press',1988,1988,'press88'),
('upi-88','upi','service name','United Press International',1988,1988,'press88'),
('bocanews-88','bocanews','title','Boca Raton News',1988,1988,'press88'),
('digest-88','digest','title','Dolphin Digest',1988,1988,'press88'),
('wiod-88','wiod','call sign','WIOD',1988,1988,'radio88'),
('wqba-88','wqba','call sign','WQBA',1988,1988,'radio88'),
('wqam-88','wqam','call sign','WQAM',1988,1988,'radio88'),
('wnws-88','wnws','call sign','WNWS',1988,1988,'radio88'),
('winz-88','winz','call sign','WINZ',1988,1988,'radio88'),
('herald-89','herald','title','Miami Herald',1989,1989,'press89'),
('ftnews-89','ftnews','title','Fort Lauderdale News',1989,1989,'press89'),
('sentinel-89','sentinel','title','Sun-Sentinel',1989,1989,'press89'),
('postpb-89','postpb','title','Palm Beach Post',1989,1989,'press89'),
('ftpress-89','ftpress','title','Fort Myers News Press',1989,1989,'press89'),
('tattler-89','tattler','title','The Sun-Tattler',1989,1989,'press89'),
('ap-89','ap','service name','Associated Press',1989,1989,'press89'),
('upi-89','upi','service name','United Press International',1989,1989,'press89'),
('bocanews-89','bocanews','title','Boca Raton News',1989,1989,'press89'),
('digest-89','digest','title','Dolphin Digest',1989,1989,'press89'),
('wiod-89','wiod','call sign','WIOD',1989,1989,'radio89'),
('wqba-89','wqba','call sign','WQBA',1989,1989,'radio89'),
('wqam-89','wqam','call sign','WQAM',1989,1989,'radio89'),
('wnws-89','wnws','call sign','WNWS',1989,1989,'radio89'),
('winz-89','winz','call sign','WINZ',1989,1989,'radio89');
INSERT INTO media_identity VALUES
('ftl-lccn','ftnews','LCCN','sn82005116',1988,1989,'ftl-cat'),
('sun-lccn','sentinel','LCCN','sn82005117',1988,1989,'sun-cat');
INSERT INTO outlet_event VALUES ('mianews','1988-12-31','ceased publication','news-end');
INSERT INTO media_entity VALUES ('cox','Cox Enterprises','organization',NULL,'news-end');
INSERT INTO media_link VALUES ('news-cox','mianews','owned_by','cox',1988,1988,'provisional','news-end','The museum identifies the parent in its account of asset disposal in 1989. Check the ownership dates independently.');
INSERT INTO outlet_event VALUES ('timespb','1987-09-25','ceased publication','times-end');
INSERT INTO media_presence VALUES ('timespb','west-palm','published_in',1987,1987,'times-end','documented');
INSERT INTO media_link VALUES
('pb-merge','timespb','merged_into','postpb',1987,1987,'documented','pb-history','The Post continued with morning and evening editions.'),
('pb-cox','postpb','owned_by','cox',1987,1987,'documented','pb-history','Ownership at merger.'),
('times-cox','timespb','owned_by','cox',1987,1987,'documented','pb-history','Ownership at merger.');
INSERT INTO directory_dispute
SELECT frame_id,entry_key,'timespb','times-end','This title ceased publication in 1987. The guide may refer to an edition of the Post or repeat an outdated name.'
FROM directory_item WHERE entry_key='Evening Times';
COMMIT;
