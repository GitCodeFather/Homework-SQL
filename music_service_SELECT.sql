SET search_path TO music_service;

-- Task 2 --
SELECT title, duration FROM track
ORDER BY duration DESC
LIMIT 1;

SELECT title FROM track
WHERE duration >= 210;

SELECT title FROM collection
WHERE release_year BETWEEN 2018 AND 2020;

SELECT name FROM artist
WHERE TRIM(name) NOT LIKE '% %';

SELECT title FROM track
WHERE title ILIKE 'мой %'
OR title ILIKE '% мой'
OR title ILIKE '% мой %'
OR title ILIKE 'мой'
OR title ILIKE 'my %'
OR title ILIKE '% my'
OR title ILIKE '% my %'
OR title ILIKE 'my';

SELECT title FROM track
WHERE string_to_array(LOWER(title), ' ') && ARRAY['мой', 'my'];


-- Task 3 --
SELECT g.genre_name, COUNT(ag.artist_id) AS artist_count FROM genre g
JOIN artist_genre ag ON g.id = ag.genre_id
GROUP BY g.genre_name;

SELECT COUNT(t.id) AS track_count FROM album a 
JOIN track t ON a.id = t.album_id
WHERE a.release_year BETWEEN 2019 AND 2020;

SELECT a.title, AVG(t.duration) AS avg_duration FROM album a
JOIN track t ON a.id = t.album_id
GROUP BY a.title;

SELECT name FROM artist a
WHERE a.id NOT IN (
	SELECT artist_id FROM artist_album aa
	JOIN album al ON aa.album_id = al.id 
	WHERE al.release_year = 2020
);

SELECT DISTINCT c.title FROM artist a
JOIN artist_album aa ON a.id = aa.artist_id 
JOIN album al ON aa.album_id = al.id 
JOIN track t ON al.id = t.album_id
JOIN collection_track ct ON t.id = ct.track_id 
JOIN collection c ON ct.collection_id = c.id 
WHERE a.name = 'Luna';


-- Task 4 --
SELECT al.title FROM album al
JOIN artist_album aa ON al.id = aa.album_id
JOIN artist_genre ag ON aa.artist_id = ag.artist_id
GROUP BY al.id, al.title, ag.artist_id  
HAVING COUNT(DISTINCT ag.genre_id) > 1;

SELECT t.title FROM track t 
LEFT JOIN collection_track ct ON t.id = ct.track_id
WHERE ct.track_id IS NULL;

SELECT a.name FROM track t 
JOIN album al ON t.album_id = al.id 
JOIN artist_album aa ON al.id = aa.album_id
JOIN artist a ON aa.artist_id = a.id 
WHERE t.duration = (SELECT MIN(duration) FROM track);

-- Названия альбомов, содержащих наименьшее количество треков.
SELECT al.title FROM album al
JOIN track t ON al.id = t.album_id
GROUP BY al.id, al.title 
HAVING COUNT(t.id) = (
	SELECT MIN(count_track) FROM (
		SELECT COUNT(t2.id) AS count_track
		FROM album al2
		JOIN track t2 ON al2.id = t2.album_id 
		GROUP BY al2.id 
	) AS album_counts
);
