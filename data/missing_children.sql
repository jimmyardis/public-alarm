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

BEGIN;
INSERT INTO source (id,url,publisher,published_at,retrieved_at) VALUES
('pell-19810611','https://www.govinfo.gov/content/pkg/GPO-CRECB-1981-pt9/pdf/GPO-CRECB-1981-pt9-7-1.pdf#page=95','Congressional Record, Senate','1981-06-11','2026-12-18'),
('monitor-19811216','https://www.csmonitor.com/1981/1216/121638.html','The Christian Science Monitor','1981-12-16','2026-12-18'),
('monitor-19831021','https://www.csmonitor.com/layout/set/amphtml/1983/1021/102149.html','The Christian Science Monitor','1983-10-21','2026-12-18'),
('marriott-19840604','https://www.govinfo.gov/content/pkg/GPO-CRECB-1984-pt11/pdf/GPO-CRECB-1984-pt11-3.pdf#page=13','Congressional Record, House','1984-06-04','2026-12-18');
INSERT INTO claim VALUES
('pell-disappearances','apa-0079','pell-19810611',
 'Senator Pell attributed to HHS an estimate of about 50,000 annual disappearances among children under 17, excluding runaways and parental custody abductions.',
 '1981-06-11','attributed estimate'),
('simon-disappearances','apa-0079','monitor-19811216',
 'The Monitor attributed to Representative Simon an estimate of about 50,000 annual disappearances apart from runaways and parental abductions.',
 '1981-12-16','reported estimate'),
('monitor-strangers','apa-0079','monitor-19831021',
 'The Monitor described 50,000 annual stranger abductions as a commonly circulated figure.',
 '1983-10-21','reported estimate'),
('marriott-disappearances','apa-0079','marriott-19840604',
 'Representative Marriott said that 50,000 children vanished each year. His remarks separately enumerated parental abductions.',
 '1984-06-04','legislative statement');
INSERT INTO provenance VALUES
('missing-pell-monitor','pell-19810611','monitor-19811216','parallel wording',
 'Pell opening under Missing Children: The Need for a Stronger Federal Role. Monitor paragraph naming Paul Simon. Distinct stated attributions. No transmission established.'),
('missing-monitor-scope','monitor-19811216','monitor-19831021','shared number, changed scope',
 'Compare Paul Simon paragraph with the 1983 passage on commonly used figures. The latter specifies strangers. No citation chain established.'),
('missing-monitor-house','monitor-19831021','marriott-19840604','shared number, changed scope',
 'House page 14793, Marriott on H.R. 4971. The numerical match does not show that Marriott relied on the Monitor.'),
('missing-house-column','marriott-19840604','goodman-1985-missing','shared number, changed scope',
 'Compare House page 14793 with the Goodman paragraph on media statistics. No evidence of direct uptake.');
COMMIT;
