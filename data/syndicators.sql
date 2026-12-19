INSERT INTO census_source(id,title,url,published,retrieved,locator,source_type) VALUES
('almanac93','International Television Almanac, 1993 edition','https://www.worldradiohistory.com/Archive-International-Television-Almanac/1993/International-Television-Almanac-1993.pdf#page=125','1993','2026-12-19','Printed page 463, Current First-Run Hour Strip, distributor column. Edition-level evidence.','trade'),
('bc-talk93','Broadcasting & Cable, June 14, 1993','https://www.worldradiohistory.com/Archive-All-BC/Broadcasting-Magazine/BC-1993/BC-1993-06-14.pdf#page=16','1993-06-14','2026-12-19','Talk Channel report, opening identification of three Multimedia titles.','trade');
INSERT INTO media_entity VALUES
('multi-ent','Multimedia Entertainment','syndicator','television','bc-talk93'),
('tribune-ent','Tribune Entertainment','syndicator','television','almanac93'),
('king-world','King World','syndicator','television','almanac93'),
('paramount','Paramount','syndicator','television','almanac93');
