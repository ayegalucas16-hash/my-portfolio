PRAGMA foreign_keys = ON;
CREATE TABLE profile (profile_id INTEGER PRIMARY KEY, full_name TEXT NOT NULL, programme TEXT, bio TEXT);
CREATE TABLE skill (skill_id INTEGER PRIMARY KEY, profile_id INTEGER NOT NULL, skill_name TEXT NOT NULL, level TEXT, FOREIGN KEY(profile_id) REFERENCES profile(profile_id));
CREATE TABLE hobby (hobby_id INTEGER PRIMARY KEY, profile_id INTEGER NOT NULL, hobby_name TEXT NOT NULL, description TEXT, FOREIGN KEY(profile_id) REFERENCES profile(profile_id));
CREATE TABLE movie (movie_id INTEGER PRIMARY KEY, profile_id INTEGER NOT NULL, title TEXT NOT NULL, release_year INTEGER, my_rank INTEGER, why_i_love_it TEXT, FOREIGN KEY(profile_id) REFERENCES profile(profile_id));
CREATE TABLE enquiry (enquiry_id INTEGER PRIMARY KEY, profile_id INTEGER NOT NULL, sender_name TEXT NOT NULL, sender_email TEXT NOT NULL, message TEXT NOT NULL, sent_at TEXT DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY(profile_id) REFERENCES profile(profile_id));

INSERT INTO profile VALUES (1, 'Lukas Omare Ayega', 'Bachelor of Science in Environmental Science', 'Environmental Science student interested in conservation, pollution control and ecosystem management.');
INSERT INTO skill(profile_id,skill_name,level) VALUES
(1,'Research and report writing','Developing'),(1,'Environmental conservation','Developing'),
(1,'Data collection and recording','Developing'),(1,'Teamwork and group projects','Developing'),
(1,'Microsoft Word','Developing'),(1,'Microsoft Excel','Developing'),
(1,'PowerPoint presentations','Developing'),(1,'English and Kiswahili','Working proficiency');
INSERT INTO hobby(profile_id,hobby_name,description) VALUES
(1,'Football','Sample entry; confirm or replace.'),(1,'Music','Sample entry; confirm or replace.'),
(1,'Environmental activities','Sample entry; confirm or replace.');
INSERT INTO movie(profile_id,title,release_year,my_rank,why_i_love_it) VALUES
(1,'The Pursuit of Happyness',2006,1,'Sample choice; replace if not a favourite.'),
(1,'Black Panther',2018,2,'Sample choice; replace if not a favourite.'),
(1,'Interstellar',2014,3,'Sample choice; replace if not a favourite.'),
(1,'Spider-Man: Into the Spider-Verse',2018,4,'Sample choice; replace if not a favourite.'),
(1,'Hidden Figures',2016,5,'Sample choice; replace if not a favourite.');

-- Required queries
SELECT * FROM profile;
SELECT title, release_year FROM movie ORDER BY my_rank;
SELECT title FROM movie WHERE release_year > 2010;
SELECT profile.full_name, hobby.hobby_name FROM profile JOIN hobby ON hobby.profile_id = profile.profile_id;
SELECT COUNT(*) FROM skill;
