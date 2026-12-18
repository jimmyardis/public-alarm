BEGIN;
INSERT INTO program VALUES ('newshour', 'The MacNeil/Lehrer NewsHour', 'public television news');
INSERT INTO broadcast (id,program_id,air_date,date_precision,title,status) VALUES
('nh-19881011','newshour','1988-10-11','day','The MacNeil/Lehrer NewsHour','broadcast_confirmed'),
('nh-19881019','newshour','1988-10-19','day','The MacNeil/Lehrer NewsHour','broadcast_confirmed');

INSERT INTO broadcast_source VALUES
('aapb-19881011','nh-19881011','https://americanarchive.org/catalog/cpb-aacip-507-833mw2907h',
 'archival transcript','Indexed opening preview and Date field, cpb-aacip-507-833mw2907h',
 '2026-12-18','NewsHour Productions, LLC, CC BY-NC-ND 4.0. Metadata and link only.'),
('aapb-19881019','nh-19881019','https://americanarchive.org/catalog/cpb-aacip-507-0p0wp9tm5k',
 'archival transcript','Date field and News Maker Interview with Frank Young, cpb-aacip-507-0p0wp9tm5k',
 '2026-12-18','NewsHour Productions, LLC, CC BY-NC-ND 4.0. Metadata and link only.');

INSERT INTO sample_target VALUES
('fall-1988-pilot','newshour','1988-09-30',NULL,'unlocated'),
('fall-1988-pilot','newshour','1988-10-03',NULL,'unlocated'),
('fall-1988-pilot','newshour','1988-10-11','nh-19881011','excerpt'),
('fall-1988-pilot','newshour','1988-10-19','nh-19881019','excerpt'),
('fall-1988-pilot','newshour','1988-10-27',NULL,'unlocated');

INSERT INTO segment (id,broadcast_id,topic)
VALUES ('nh-19881019-fda','nh-19881019','Expedited drug development for severe illnesses');
INSERT INTO broadcast_claim VALUES
('nh-19881019-time','nh-19881019-fda','FDA commissioner Frank Young',
 'Young estimated that successful implementation could shorten total standard drug development time by roughly one third to one half.',
 'aapb-19881019','Young response to the question about larger Phase II tests, after the baseball analogy','conditional forecast, outcome unverified'),
('nh-19881019-supply','nh-19881019-fda','FDA commissioner Frank Young',
 'Young expected few experimental treatments to become available immediately.',
 'aapb-19881019','Young response to the question about near-term availability for people with AIDS or cancer','attributed expectation, outcome unverified');
INSERT INTO source (id,url,publisher,published_at,retrieved_at) VALUES
('cfr-2003-312-e','https://www.govinfo.gov/content/pkg/CFR-2003-title21-vol5/pdf/CFR-2003-title21-vol5-part312.pdf#page=31',
 'U.S. Government Printing Office','2003','2026-12-18');
INSERT INTO broadcast_claim_context VALUES
('nh-19881019-time','cfr-2003-312-e','21 CFR Part 312, Subpart E, section 312.80 and source note',
 'The 2003 codification traces the procedures to 53 FR 41523, October 21, 1988. The purpose provision establishes intent. It supplies no measured development-time savings.');
COMMIT;
