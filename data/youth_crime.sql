BEGIN;
INSERT INTO source (id,url,publisher,published_at,retrieved_at) VALUES
('fox-1996','https://bjs.ojp.gov/content/pub/pdf/tjvfox2.pdf','James Alan Fox, report prepared for the Bureau of Justice Statistics','1996-03','2026-12-18'),
('bjs-1976-2005','https://bjs.ojp.gov/content/pub/pdf/htius.pdf#page=19','Bureau of Justice Statistics, Homicide Trends in the United States',NULL,'2026-12-18');
INSERT INTO claim VALUES
('fox-constant','apa-0038','fox-1996','Fox projected almost 5,000 homicide offenders ages 14 to 17 in 2005 under unchanged age, race and sex specific rates.','1996-03','conditional projection'),
('fox-higher','apa-0038','fox-1996','Fox expected substantially more than 5,000 if conditions for youth continued to worsen.','1996-03','directional forecast');
INSERT INTO outcome_series VALUES
('bjs-teen-count','apa-0038','bjs-1976-2005','United States','Ages 14 to 17','Homicide offenders','estimated offenders',
 'Offender age trends table, Homicide Offenders by Age, pages 2 and 3 of 3, second age column',
 'FBI Supplementary Homicide Reports with BJS weighting and imputation of unidentified offender characteristics.'),
('bjs-teen-rate','apa-0038','bjs-1976-2005','United States','Ages 14 to 17','Homicide offending rate','offenders per 100,000 people ages 14 to 17',
 'Offender age trends table, Homicide Offending Rates per 100,000 Population by Age, pages 1 and 2 of 3, second age column',
 'Same underlying records as the count series. Rates displayed to one decimal place.');
WITH observations(year,offenders,rate) AS (VALUES
    (1976,1903,11.4), (1977,1771,10.7), (1978,1709,10.5), (1979,1996,12.4),
    (1980,2087,13.0), (1981,1940,12.2), (1982,1734,11.1), (1983,1557,10.2),
    (1984,1359,9.2),  (1985,1545,10.5), (1986,1851,12.7), (1987,1867,12.9),
    (1988,2421,16.8), (1989,2638,18.5), (1990,3428,25.7), (1991,3777,28.1),
    (1992,3827,28.0), (1993,4320,31.3), (1994,4384,31.2), (1995,3653,25.1),
    (1996,3126,21.0), (1997,2677,17.5), (1998,2133,13.7), (1999,1736,11.1),
    (2000,1533,9.5),  (2001,1512,9.3),  (2002,1477,9.0),  (2003,1474,8.8),
    (2004,1546,9.1),  (2005,1612,9.3)
)
INSERT INTO annual_estimate
SELECT 'bjs-teen-count',year,offenders FROM observations
UNION ALL SELECT 'bjs-teen-rate',year,rate FROM observations;
INSERT INTO forecast VALUES
('fox-constant','bjs-teen-count',1994,2005,5000,'nearly',
 'Projected demographic change with fixed within-group offending rates.',
 'Discussion of Figure 15 and methodological note on unidentified offenders'),
('fox-higher','bjs-teen-count',1994,2005,5000,'above',
 'Deteriorating social conditions and rising offending rates.',
 'Paragraph immediately following the demographic projection for Figure 15');
INSERT INTO evidence VALUES
('bjs-constant','fox-constant','bjs-1976-2005','qualifies',NULL,
 'The estimated count declined and rates changed. The constant-rate assumption did not describe the observed trajectory.'),
('bjs-higher','fox-higher','bjs-1976-2005','contradicts',NULL,
 'The later estimate was below the predicted threshold. This comparison cannot identify the causes of the decline.');
COMMIT;

BEGIN;
INSERT INTO source (id,url,publisher,published_at,retrieved_at) VALUES
('diiulio-1996','https://www.brookings.edu/articles/stop-crime-where-it-starts/','John J. DiIulio, Jr., Brookings','1996-07-31','2026-12-18'),
('arrests-1995','https://www.ojp.gov/pdffiles/163813.pdf','OJJDP, Juvenile Arrests 1995','1997-02','2026-12-18'),
('arrests-1996','https://www.ojp.gov/pdffiles/arrest96.pdf','OJJDP, Juvenile Arrests 1996','1997-11','2026-12-18'),
('arrests-2010','https://ojjdp.ojp.gov/sites/ojjdp/files/pubs/242770.pdf#page=4','OJJDP, Juvenile Arrests 2010','2013-12','2026-12-18');
INSERT INTO claim VALUES
('diiulio-2010','apa-0038','diiulio-1996',
 'DiIulio attributed to most experts an expectation that the number of juveniles arrested for four violent offenses would more than double by 2010.',
 '1996-07-31','attributed projection with unspecified baseline');
INSERT INTO outcome VALUES
('vci-1995','apa-0038','1995','Violent Crime Index arrests, US under 18',147700,'arrests','arrests-1995','National estimates by most serious offense, Violent Crime Index row.'),
('vci-1996','apa-0038','1996','Violent Crime Index arrests, US under 18',135100,'arrests','arrests-1996','National estimates by most serious offense, Violent Crime Index row.'),
('vci-2010','apa-0038','2010','Violent Crime Index arrests, US under 18',75900,'arrests','arrests-2010','Page 4, Violent Crime Index row. See also the bulletin discussion of counting arrest events.');
INSERT INTO evidence VALUES
('diiulio-proxy','diiulio-2010','arrests-2010','qualifies','2013-12',
 'The closest event series declined from both 1995 and 1996. Arrest events can count one person more than once. The essay supplies no exact baseline or deduplication convention.');
COMMIT;
