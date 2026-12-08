-- Apply once to a database initialized with ontology/broadcast.sql.
BEGIN;
INSERT INTO program VALUES ('nbc-special','NBC television specials','network special');
INSERT INTO broadcast (id,program_id,air_date,date_precision,title,status)
VALUES ('nbc-19881025-devil-worship','nbc-special','1988-10-25','day','Devil Worship: Exposing Satan''s Underground','broadcast_confirmed');
INSERT INTO broadcast_source VALUES
('upi-19881022','nbc-19881025-devil-worship','https://www.upi.com/Archives/1988/10/22/Geraldo-the-devil-made-him-do-it/3473593496000/','advance reporting','Opening paragraphs identify host, scheduled date and network','2026-12-08','Metadata and link only'),
('lat-19881027','nbc-19881025-devil-worship','https://www.latimes.com/archives/la-xpm-1988-10-27-ca-449-story.html','post-air reporting','Opening ratings paragraph identifies title and Tuesday airing','2026-12-08','Metadata and link only');
COMMIT;
