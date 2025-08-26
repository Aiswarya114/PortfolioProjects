select * from spotify

/* TOP 10 MOST POPULAR TRACKS */
SELECT id, name, artists, popularity from spotify ORDER BY popularity DESC LIMIT 10

/*AVERAGE POPULARITY BY GENRE*/
SELECT GENRE, AVG(POPULARITY) AS avg_popularity from spotify GROUP BY GENRE ORDER BY avg_popularity DESC

/*TRACKS WITH EXPLICIT CONTENT*/
SELECT name, explicit from spotify WHERE explicit = TRUE 

/*COUNT OF TRACKS PER GENRE*/
SELECT genre, COUNT(*) AS track_count FROM spotify GROUP BY genre ORDER BY track_count DESC

/*TRACKS LONGER THAN 5 MINUTES*/
SELECT name, duration_ms FROM spotify WHERE duration_ms>300000 -- 5 minutes in millisesonds

/*MOST FREQUENT ARTISTS*/
SELECT artists, COUNT(*) AS track_count FROM spotify GROUP BY artists ORDER BY track_count DESC

/*LONGEST AND SHORTEST TRACKS*/
SELECT name AS longest_track, duration_ms FROM spotify ORDER BY duration_ms DESC LIMIT 1 -- longest
SELECT name AS shortest_track, duration_ms FROM spotify ORDER BY duration_ms ASC LIMIT 1 -- shortest

/*TRACKS BY SPECIFIC ARTIST*/
SELECT name, artists FROM spotify where artists LIKE '%BTS%'

/*POPULARITY DISTRIBUTION BUCKETS*/
SELECT
     CASE 
	    WHEN popularity BETWEEN 0 AND 20 THEN '0-20'
		WHEN popularity BETWEEN 21 AND 40 THEN '21-40'
		WHEN popularity BETWEEN 41 AND 60 THEN '41-60'
		WHEN popularity BETWEEN 61 AND 80 THEN '61-80'
		ELSE '81-100'
	 END AS popularity_range , COUNT(*) AS track_count FROM spotify 
	 GROUP BY popularity_range
	 ORDER BY popularity_range





		

