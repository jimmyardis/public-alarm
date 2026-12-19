INSERT INTO census_source(id,title,url,published,retrieved,locator,source_type)
SELECT 'net88',title,replace(url,'#page=158','#page=157'),published,retrieved,
       'Dolphins on the Air, printed pages 308 and 309. WIOD introduction and four columns of radio listings.',source_type
FROM census_source WHERE id='dolphins88'
UNION ALL
SELECT 'net89',title,replace(url,'#page=170','#page=168'),published,retrieved,
       'Dolphins on the Air, printed page 331. WIOD introduction and first two columns.',source_type
FROM census_source WHERE id='dolphins89'
UNION ALL
SELECT 'net89b',title,replace(url,'#page=170','#page=169'),published,retrieved,
       'Printed page 332. Two continuation columns above the WQBA heading.',source_type
FROM census_source WHERE id='dolphins89';

INSERT INTO distribution_panel VALUES
('net88',1988,'Dolphin Network','fl','net88',36,81),
('net89',1989,'Dolphin Network','fl','net89',36,81);
INSERT INTO distribution_page VALUES
('net88',308,32,'net88'),('net88',309,47,'net88'),
('net89',331,32,'net89'),('net89',332,47,'net89b');
INSERT INTO distribution_match VALUES
('net88','WIOD','AM',610,'mia-am88','WIOD','Guide identifies Miami flagship. Miami winter directory independently matches call and frequency.'),
('net89','WIOD','AM',610,'mia-am89','WIOD','Guide identifies Miami flagship. Miami winter directory independently matches call and frequency.');
