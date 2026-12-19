INSERT INTO source(id,url,publisher,published_at,retrieved_at) VALUES
('mcarthur-2001','https://pmc.ncbi.nlm.nih.gov/articles/PMC1275967/','Western Journal of Medicine','2001-12','2026-12-19');
INSERT INTO portrayal_frame VALUES
('la-tv-9697','apa-0080','mcarthur-2001','McArthur et al., 175(6), 380–384. Methods, Results and Table 1. DOI 10.1136/ewjm.175.6.380',
 'Los Angeles County, California','Late afternoon and evening local TV news across nine channels, seven English and two Spanish.',
 1134,63,'State mortality files, grouped by ICD-9-CM external cause for the same study period.',
 'The researchers retained the story closest to the incident, using the longer story for simultaneous reports.',
 'Table 1 omits railway, nontraffic motor vehicle, watercraft and undetermined intent categories due to small numbers.');
INSERT INTO portrayal_month VALUES
('la-tv-9697','1996-11'),('la-tv-9697','1997-03'),('la-tv-9697','1997-05');
INSERT INTO portrayal_cause VALUES
('la-tv-9697','E810-E819','Road traffic crashes',1,216,63.9),
('la-tv-9697','E840-E848','Air and other transport',1,3,100.0),
('la-tv-9697','E850-E869','Accidental poisoning',1,129,3.9),
('la-tv-9697','E880-E888','Falls',1,56,12.5),
('la-tv-9697','E890-E899','Fire',1,14,100.0),
('la-tv-9697','E900-E909','Natural and environmental',1,1,100.0),
('la-tv-9697','E910-E915','Submersion',1,26,26.9),
('la-tv-9697','E916-E928','Other accidents',1,31,6.5),
('la-tv-9697','E950-E959','Suicide and self-inflicted injury',0,188,5.9),
('la-tv-9697','E960-E969','Homicide and assault',0,307,97.7),
('la-tv-9697','E970-E979','Legal intervention',0,2,100.0);
INSERT INTO claim VALUES
('la-low-portrayal','apa-0080','mcarthur-2001','Accidental poisoning deaths received disproportionately little coverage in the sampled local news.','2001-12','retrospective_assessment');
INSERT INTO evidence VALUES
('la-table1','la-low-portrayal','mcarthur-2001','supports','2001-12','Within-study comparison only. The two largest accidental categories by death count differ by 60.0 percentage points. Visibility, delayed attribution and access to scenes may differ.');
