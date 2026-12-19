INSERT INTO source(id,url,publisher,published_at,retrieved_at) VALUES
('g4120','https://news.gallup.com/poll/4120/gambling-america.aspx','Gallup','1998-12-09','2026-12-19'),
('g4024','https://news.gallup.com/poll/4024/public-concern-over-y2k-computer-glitch-drops-awareness-grows.aspx','Gallup','1999-03-12','2026-12-19'),
('g3607','https://news.gallup.com/poll/3607/americans-verge-y2k-complacency.aspx','Gallup','1999-09-10','2026-12-19'),
('g3424','https://news.gallup.com/poll/3424/public-considers-major-y2k-computer-failures-unlikely.aspx','Gallup','1999-12-08','2026-12-19'),
('g3394','https://news.gallup.com/poll/3394/american-concern-about-y2k-continues-drop.aspx','Gallup','1999-12-22','2026-12-19'),
('cdc-4817','https://www.cdc.gov/mmwr/preview/mmwrhtml/mm4817a5.htm','CDC','1999-05-07','2026-12-19'),
('gao-290','https://www.gao.gov/assets/aimd-00-290.pdf#page=8','GAO','2000-09-12','2026-12-19');

INSERT INTO poll_wave VALUES
('wave-4120','1998-12-09','1998-12-13','US adults','telephone',1032,'g4120','Survey methods, total sample'),
('wave-4024','1999-03-05','1999-03-07','US adults','telephone',1021,'g4024','Survey methods, total sample'),
('wave-3607','1999-08-25','1999-08-29','US adults','telephone',1014,'g3607','Survey methods, total sample'),
('wave-3424','1999-11-18','1999-11-21','US adults','telephone',1010,'g3424','Survey methods, total sample'),
('wave-3394','1999-12-16','1999-12-19','US adults','telephone',1010,'g3394','Survey methods, total sample');
INSERT INTO poll_item VALUES
('y2k-awareness','apa-0040','Seen or heard about Y2K','A great deal','self-report'),
('y2k-general','apa-0040','Expected problems from computer errors','Major','general'),
('y2k-personal','apa-0040','Expected problems from computer errors','Major','personal');
INSERT INTO poll_result VALUES
('wave-4120','y2k-awareness',39,NULL,'g3394','Trend table 1, first response column'),
('wave-4120','y2k-general',34,NULL,'g3394','Trend table 2, first response column'),
('wave-4120','y2k-personal',14,NULL,'g3394','Trend table 3, first response column'),
('wave-4024','y2k-awareness',56,NULL,'g3394','Trend table 1, first response column'),
('wave-4024','y2k-general',21,NULL,'g3394','Trend table 2, first response column'),
('wave-4024','y2k-personal',9,NULL,'g3394','Trend table 3, first response column'),
('wave-3607','y2k-awareness',64,NULL,'g3394','Trend table 1, first response column'),
('wave-3607','y2k-general',11,NULL,'g3394','Trend table 2, first response column'),
('wave-3607','y2k-personal',7,NULL,'g3394','Trend table 3, first response column'),
('wave-3424','y2k-awareness',70,NULL,'g3394','Trend table 1, first response column'),
('wave-3424','y2k-general',12,NULL,'g3394','Trend table 2, first response column'),
('wave-3424','y2k-personal',3,NULL,'g3394','Trend table 3, first response column'),
('wave-3394','y2k-awareness',67,NULL,'g3394','Trend table 1, first response column'),
('wave-3394','y2k-general',7,NULL,'g3394','Trend table 2, first response column'),
('wave-3394','y2k-personal',3,NULL,'g3394','Trend table 3, first response column');

INSERT INTO case_event VALUES
('omb-start','apa-0040','1997-05',NULL,'readiness','OMB reported 21% compliance among mission-critical systems across 24 major federal departments and agencies.','This measures systems in the reporting inventory. The composition could change.','gao-290','AIMD-00-290, p. 6'),
('council','apa-0040','1998-02',NULL,'response','The President established a council to coordinate the response across governments and work with industry.','A coordination measure alone cannot establish how many failures were avoided.','gao-290','AIMD-00-290, p. 6'),
('cdc-survey','apa-0040','1999-05-07',NULL,'assessment','CDC published a mean readiness of 77% across ten public health functions. Responses arrived from December 1998 through February 1999.','Only 29 states responded. Their agencies covered 75% of the US population. This survey uses a different denominator from OMB.','cdc-4817','MMWR 48(17), survey results and Table 1'),
('omb-end','apa-0040','1999-12',NULL,'readiness','OMB reported 99.9% compliance for mission-critical systems at the major federal agencies.','A compliance designation cannot guarantee uninterrupted operation.','gao-290','AIMD-00-290, p. 6'),
('dod-backup','apa-0040','2000-01-01','dod-ground','disruption','Defense reported a failure in ground processing for satellite intelligence. Backup procedures preserved priority work at reduced capacity.','The report dates the announcement. The failure followed the Greenwich rollover.','gao-290','AIMD-00-290, p. 7, Defense example'),
('dod-return','apa-0040','2000-01-03','dod-ground','recovery','Defense reported that the ground system returned to full operation.','This is the recovery of the same incident.','gao-290','AIMD-00-290, p. 7, Defense example'),
('medicare','apa-0040','2000-02','hcfa-dates','disruption','By mid-February, 45 Medicare contractors had received at least 50,475 claims dated 1900 or 2099 from 872 submitters.','The count is a lower bound on claims. The number of distinct patients and total claims processed are unknown here.','gao-290','AIMD-00-290, p. 7, HCFA example'),
('gao-review','apa-0040','2000-09-12',NULL,'assessment','GAO described most reported federal errors during the century transition and leap day as minor. Repairs and contingencies limited serious disruptions.','This retrospective account draws on agency reports. It cannot measure losses without intervention.','gao-290','AIMD-00-290, pp. 6-7');

INSERT INTO claim VALUES
('y2k-major','apa-0040','g3394','In the final wave, 7% expected major Y2K problems generally and 3% expected major personal problems.','1999-12-22','reported_expectation'),
('y2k-mitigation','apa-0040','gao-290','Federal contingency measures helped preserve service during some rollover failures.','2000-09-12','institutional_assessment');
INSERT INTO evidence VALUES
('y2k-forecast-limit','y2k-major','gao-290','inconclusive','2000-09-12','Reported federal disruptions cover a narrower population than the survey and have no matched threshold for major problems.'),
('y2k-defense','y2k-mitigation','gao-290','supports','2000-09-12','Same-source illustration only. Defense described backup processing at reduced capacity on p. 7.');
