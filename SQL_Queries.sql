-- Query 1: Display profile
SELECT * FROM profile;

-- Query 2: Display movies by ranking
SELECT * FROM movie
ORDER BY my_rank;

-- Query 3: Movies released after 2010
SELECT * FROM movie
WHERE release_year > 2010;

-- Query 4: Display profile name and hobbies
SELECT profile.full_name, hobby.hobby_name
FROM profile
JOIN hobby ON profile.profile_id = hobby.profile_id;

-- Query 5: Count all skills
SELECT COUNT(*) AS total_skills
FROM skill;