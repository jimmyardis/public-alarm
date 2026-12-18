BEGIN;
INSERT INTO source (id,url,publisher,published_at,retrieved_at) VALUES
('goodman-1985-missing','https://www.washingtonpost.com/archive/politics/1985/07/10/missing-children-facts-and-fears/9223689c-8435-44ba-909f-bbdc9e5f64fd/','The Washington Post','1985-07','2026-12-18'),
('nismart-overview','https://www.ojp.gov/pdffiles1/ojjdp/196465.pdf','OJJDP, NCJ 196465','2002-10','2026-12-18'),
('nismart-family','https://www.ojp.gov/sites/ojp/files/archives/html/ojjdp/nismart/02/ns4.html','OJJDP, NCJ 196466','2002-10','2026-12-18'),
('nismart-nonfamily','https://www.ojp.gov/sites/ojp/files/archives/html/ojjdp/nismart/03/ns4.html','OJJDP, NCJ 196467','2002-10','2026-12-18');

INSERT INTO claim VALUES ('goodman-media-figures','apa-0079','goodman-1985-missing',
 'Ellen Goodman reported that media accounts circulated estimates of 1.5 million missing children and 50,000 annual abductions.',
 '1985-07','columnist reporting figures in circulation');
INSERT INTO evidence VALUES ('nismart-comparability','goodman-media-figures','nismart-overview','qualifies','2002-10',
 'Tables 2 and 3 distinguish missing status from episode type. Different reference periods and undefined earlier categories preclude a direct numerical test.');

WITH estimates(id,source,locator,population,measure,value,lo,hi) AS (VALUES
('all-caretaker','overview','Table 2','All missing categories','Caretaker missing',1315600,1131100,1500100),
('all-reported','overview','Table 2','All missing categories','Reported missing',797500,645400,949500),
('family-all','family','Table 2','Family abduction','All qualifying children',203900,151700,256100),
('family-caretaker','family','Table 2','Family abduction','Caretaker missing',117200,79000,155400),
('family-reported','family','Table 2','Family abduction','Reported missing',56500,22600,90400),
('nonfamily-all','nonfamily','Table 1','Nonfamily abduction','All qualifying children',58200,24100,92400),
('nonfamily-caretaker','nonfamily','Table 1','Nonfamily abduction','Caretaker missing',33000,2000,64000),
('nonfamily-reported','nonfamily','Table 1','Nonfamily abduction','Reported missing',12100,100,31000),
('narrow-all','nonfamily','Table 1','Stereotypical kidnapping','All qualifying children',115,60,170),
('narrow-reported','nonfamily','Table 1, paragraph mark note','Stereotypical kidnapping','Caretaker and reported missing',90,35,140),
('runaway-reported','overview','Table 3','Runaway or thrownaway','Reported missing',357600,238000,477200),
('lost-reported','overview','Table 3','Involuntary, lost or injured','Reported missing',61900,19700,104100),
('benign-reported','overview','Table 3','Benign explanation','Reported missing',340500,256000,425000)
)
INSERT INTO benchmark
SELECT 'nis2-' || id, 'apa-0079', 'nismart-' || source, locator, 1999,
       'United States', population, measure, 'children', value, lo, hi,
       CASE WHEN id='nonfamily-reported' THEN 'below' ELSE 'exact' END,
       CASE WHEN id='nonfamily-reported' THEN 'Very small sample. Authors flag estimate and interval as unreliable.' END
FROM estimates;
COMMIT;
