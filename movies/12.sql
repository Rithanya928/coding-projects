SELECT m.title FROM movies m
JOIN stars s ON m.id = movie_id
JOIN people p ON s.person_id = p.id
WHERE p.name IN ('Johnny Depp','Helena Bonham carter')
GROUP BY m.title
HAVING COUNT(DISTINCT p.name)=2;
