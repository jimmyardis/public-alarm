-- Apply once to a database initialized with ontology/broadcast.sql.
BEGIN;
INSERT INTO program VALUES ('nbc-special','NBC television specials','network special');
INSERT INTO broadcast (id,program_id,air_date,date_precision,title,status)
VALUES ('nbc-19881025-devil-worship','nbc-special','1988-10-25','day','Devil Worship: Exposing Satan''s Underground','broadcast_confirmed');
INSERT INTO broadcast_source VALUES
('upi-19881022','nbc-19881025-devil-worship','https://www.upi.com/Archives/1988/10/22/Geraldo-the-devil-made-him-do-it/3473593496000/','advance reporting','Opening paragraphs identify host, scheduled date and network','2026-12-08','Metadata and link only'),
('lat-19881027','nbc-19881025-devil-worship','https://www.latimes.com/archives/la-xpm-1988-10-27-ca-449-story.html','post-air reporting','Opening ratings paragraph identifies title and Tuesday airing','2026-12-08','Metadata and link only');
INSERT INTO broadcast_source VALUES
('broadcasting-19881031','nbc-19881025-devil-worship','https://www.worldradiohistory.com/Archive-All-BC/Broadcasting-Magazine/BC-1988/BC-1988-10-31.pdf#page=32','trade press','Page 32, Rivera article, reports network time slot and affiliate preemptions','2026-12-13','Metadata and link only');
COMMIT;

-- A critic's attribution belongs in the episode ledger until the tape is reviewed.
BEGIN;
INSERT INTO source (id,url,publisher,published_at,retrieved_at) VALUES
('wp-shales-19881027','https://www.washingtonpost.com/archive/lifestyle/1988/10/27/the-devil-to-pay/9b39d002-c2ae-42b7-82ae-e4794598142f/','The Washington Post','1988-10-27','2026-12-18'),
('ojp-136592','https://www.ojp.gov/ncjrs/virtual-library/abstracts/investigators-guide-allegations-ritual-child-abuse','Office of Justice Programs, NCJ 136592','1992','2026-12-18'),
('goodman-154415','https://www.ojp.gov/pdffiles1/Digitization/154415NCJRS.pdf','Goodman et al., final report to the National Center on Child Abuse and Neglect, NCJ 154415',NULL,'2026-12-18');
INSERT INTO claim VALUES
('rivera-1988-conditional','apa-0026','wp-shales-19881027',
 'According to reviewer Tom Shales, Rivera raised the possibility that babies were being deliberately conceived for ritual sacrifice.',
 '1988-10-25','reported possibility, secondary attribution');
INSERT INTO evidence VALUES
('rivera-1992-guide','rivera-1988-conditional','ojp-136592','qualifies','1992',
 'NCJ 136592, annotation and abstract. The guide questions widespread organized abuse and calls for case-specific investigation. It does not adjudicate the particular claim.'),
('rivera-goodman-study','rivera-1988-conditional','goodman-154415','inconclusive',NULL,
 'Study 1, discussion of corroboration before the clinician belief question. Some respondents described documented abuse with ritual features. This does not establish a coordinated network or the specific practice alleged. The report cites Lanning, so its literature review is not independent of the guide.');
COMMIT;
