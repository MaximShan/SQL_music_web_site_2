INSERT INTO Genres (name) VALUES
('Rock'),
('Pop'),
('Hip-Hop');


INSERT INTO Artists (name) VALUES
('Adele'),
('Drake'),
('Muse'),
('Zivert');


INSERT INTO Artist_Genres (artist_id, genre_id) VALUES
(1, 2),
(2, 3), 
(3, 1), 
(4, 2); 


INSERT INTO Albums (title, release_year) VALUES
('25', 2019),
('Scorpion', 2018),
('Simulation Theory', 2020);


INSERT INTO Artist_Albums (artist_id, album_id) VALUES
(1, 1),
(2, 2),
(3, 3);


INSERT INTO Tracks (album_id, title, duration) VALUES
(1, 'Hello my love', 300),
(1, 'Skyfall', 285),
(2, 'Gods Plan', 210),
(2, 'In my feelings', 230),
(3, 'Pressure', 250),
(3, 'My universe', 260);


INSERT INTO Collections (title, release_year) VALUES
('Best of 2018', 2018),
('Top Hits 2019', 2019),
('Summer 2020', 2020),
('My Favorites', 2021);


INSERT INTO Track_Collections (track_id, collection_id) VALUES
(1, 2),
(3, 1),
(4, 2),
(5, 3),
(6, 4);