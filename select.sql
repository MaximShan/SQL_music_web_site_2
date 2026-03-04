SELECT title, duration
FROM Tracks
ORDER BY duration DESC
LIMIT 1;


SELECT title
FROM Tracks
WHERE duration >= 210;


SELECT title
FROM Collections
WHERE release_year BETWEEN 2018 AND 2020;


SELECT name
FROM Artists
WHERE name NOT LIKE '% %';


SELECT title
FROM Tracks
WHERE LOWER(title) LIKE '%my%'
   OR LOWER(title) LIKE '%мой%';
   

SELECT g.name, COUNT(ag.artist_id) AS artist_count
FROM Genres g
LEFT JOIN Artist_Genres ag ON g.id = ag.genre_id
GROUP BY g.name;

SELECT COUNT(t.id) AS track_count
FROM Tracks t
JOIN Albums a ON t.album_id = a.id
WHERE a.release_year BETWEEN 2019 AND 2020;


SELECT a.title, AVG(t.duration) AS avg_duration
FROM Albums a
JOIN Tracks t ON a.id = t.album_id
GROUP BY a.title;


SELECT name
FROM Artists
WHERE id NOT IN (
    SELECT aa.artist_id
    FROM Artist_Albums aa
    JOIN Albums a ON aa.album_id = a.id
    WHERE a.release_year = 2020
);


SELECT DISTINCT c.title
FROM Collections c
JOIN Track_Collections tc ON c.id = tc.collection_id
JOIN Tracks t ON tc.track_id = t.id
JOIN Albums a ON t.album_id = a.id
JOIN Artist_Albums aa ON a.id = aa.album_id
JOIN Artists ar ON aa.artist_id = ar.id
WHERE ar.name = 'Adele';