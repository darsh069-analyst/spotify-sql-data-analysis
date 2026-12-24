-- SQL Project -- Spotify Dataset

DROP TABLE IF EXISTS spotify;
CREATE TABLE spotify (
    artist VARCHAR(255),
    track VARCHAR(255),
    album VARCHAR(255),
    album_type VARCHAR(50),
    danceability FLOAT,
    energy FLOAT,
    loudness FLOAT,
    speechiness FLOAT,
    acousticness FLOAT,
    instrumentalness FLOAT,
    liveness FLOAT,
    valence FLOAT,
    tempo FLOAT,
    duration_min FLOAT,
    title VARCHAR(255),
    channel VARCHAR(255),
    views FLOAT,
    likes BIGINT,
    comments BIGINT,
    licensed BOOLEAN,
    official_video BOOLEAN,
    stream BIGINT,
    energy_liveness FLOAT,
    most_played_on VARCHAR(50)
);

--EDA

SELECT COUNT(*) FROM spotify;

SELECT COUNT(DISTINCT artist) FROM spotify;

SELECT COUNT(DISTINCT album) FROM spotify;

SELECT DISTINCT album_type FROM spotify;

SELECT MAX(duration_min) FROM spotify;
SELECT MIN(duration_min) FROM spotify;

SELECT * FROM spotify
WHERE duration_min = 0

DELETE FROM spotify
WHERE duration_min = 0;


SELECT DISTINCT most_played_on FROM spotify;


/*
-- Data Analysis on the dataset --

QUERIES
Q1. Retrieve the names of all tracks that have more than 1 billion streams.
Q2. List all albums along with their respective artists.
Q3. Get the total number of comments for tracks where licensed = TRUE.
Q4. Find all tracks that belong to the album type single.
Q5. Count the total number of tracks by each artist.
Q6. Calculate the average danceability of tracks in each album.
Q7. Find the top 5 tracks with the highest energy values.
Q8. List all tracks along with their views and likes where official_video = TRUE.
Q9. For each album, calculate the total views of all associated tracks.
Q10. Retrieve the track names that have been streamed on Spotify more than YouTube.
Q11. Find the top 3 most-viewed tracks for each artist using window functions.
Q12. Write a query to find tracks where the liveness score is above the average.
Q13. Use a WITH clause to calculate the difference between the highest and lowest energy values for tracks in each album.
Q14. Find tracks where the energy-to-liveness ratio is greater than 1.2.
Q15. Calculate the cumulative sum of likes for tracks ordered by the number of views, using window functions.
*/

--QUERIES SOLUTION:
-- 1. Retrieve the names of all tracks that have more than 1 billion streams.

SELECT * FROM spotify
WHERE stream > 1000000000; 

-- Q2. List all albums along with their respective artists.

SELECT
	DISTINCT album, album_type, artist --1
FROM spotify
ORDER BY 1

-- Q3. Get the total number of comments for tracks where licensed = TRUE.

SELECT 
	SUM(comments) as total_comments
FROM spotify
WHERE licensed = 'true'

-- Q4. Find all tracks that belong to the album type single.

SELECT * FROM spotify
WHERE album_type ILIKE 'single'

-- Q5. Count the total number of tracks by each artist.
SELECT 
	artist, -- 1
	COUNT(*) as  total_song -- 2
FROM spotify
GROUP BY artist
ORDER BY 2 DESC

-- Q6. Calculate the average danceability of tracks in each album.

SELECT
	album, --1
	avg(danceability) as avg_danceability --2
FROM spotify
GROUP BY 1

-- Q7. Find the top 5 tracks with the highest energy values.

SELECT 
	track, --1 
	MAX(energy) --2
FROM spotify
GROUP BY 1
order by 2 DESC
LIMIT 5

-- Q8. List all tracks along with their views and likes where official_video = TRUE.

SELECT 
	track, --1 
	SUM(views) as Total_views, --2
	SUM(likes) as Total_likes --3
FROM spotify
WHERE official_video = 'true'
GROUP BY 1
order by 2 DESC

-- Q9. For each album, calculate the total views of all associated tracks.

SELECT 
	album, --1
	track, --2
	SUM(views) AS total_views --3
FROM spotify
GROUP BY 1, 2
ORDER BY 3 DESC

-- Q10. Retrieve the track names that have been streamed on Spotify more than YouTube.

SELECT * FROM
(SELECT 
	track, --1
	-- most_played_on,
	COALESCE(SUM(CASE WHEN most_played_on = 'Youtube' THEN stream END), 0) AS streamed_on_youtube,
	COALESCE(SUM(CASE WHEN most_played_on = 'Spotify' THEN stream END), 0) AS streamed_on_spotify
FROM spotify
GROUP BY 1
)
WHERE 
	streamed_on_spotify > streamed_on_youtube
	AND
	streamed_on_youtube <> 0 

-- Q11. Find the top 3 most-viewed tracks for each artist using window functions.

WITH ranking_artist
AS 
(
SELECT
	artist, --1
	track,	--2
	SUM(views)	AS total_views,	--3
	DENSE_RANK() OVER(PARTITION BY artist ORDER BY SUM(views) DESC) AS rank
FROM spotify
GROUP BY 1,2
ORDER BY 1,3 DESC
)
SELECT * FROM ranking_artist
WHERE rank <= 3


-- Q12. Write a query to find tracks where the liveness score is above the average.

SELECT track, artist, liveness FROM spotify
where liveness > (SELECT AVG(liveness) FROM spotify);

-- Q13. Use a WITH clause to calculate the difference between the highest and lowest energy values for tracks in each album.

WITH cte AS
(
SELECT
	album,
	MAX(energy) as highest_energy,
	MIN(energy) as lowest_energy
FROM spotify
GROUP BY 1
)
SELECT 
	album,
	highest_energy - lowest_energy AS energy_difference
FROM cte
ORDER BY 2 DESC

-- Q14. Find tracks where the energy-to-liveness ratio is greater than 1.2.

SELECT
	tracks,
	energy,
	li
FROM spotify

-- Q15. Calculate the cumulative sum of likes for tracks ordered by the number of views, using window functions.

SELECT * FROM spotify
