-- jour 4

-- Select the database
USE skillnest;

-- Display all courses
SELECT * FROM courses;

-- Display the title, trainer and price
SELECT title, trainer, price FROM courses;

-- Display published courses
SELECT * FROM courses WHERE status = 'published';

-- Display free courses
SELECT * FROM courses WHERE price = 0;

-- Display debutant courses in French
SELECT * FROM courses WHERE level = 'debutant' AND language = 'fr';

-- Display courses price between 100 and 300 
SELECT * FROM courses WHERE price BETWEEN 100 AND 300;

-- Display courses who has Fundamentals in their title
SELECT * FROM courses WHERE title LIKE '%Fundamentals%';

-- Display courses in Arabic or English
SELECT * FROM courses WHERE language IN ('ar', 'en');

-- Sort courses from new to old
SELECT * FROM courses ORDER BY published_at DESC;

-- Display the top 5 highest-rated courses
SELECT * FROM courses WHERE rating IS NOT NULL ORDER BY rating DESC LIMIT 5;

-- Display trainers without duplicates
SELECT DISTINCT trainer FROM courses;

-- Display courses without a rating
SELECT * FROM courses WHERE rating IS NULL;


-- jour 5

SELECT COUNT(*) FROM courses WHERE status = 'published';

SELECT Round(AVG(price), 2) from courses WHERE price > 0;


-- 
SELECT MIN(price) , MAX(price) from courses;


-- Nombre total des inscriptions
SELECT SUM(enrollments) FROM courses;


-- Chiffre d'affaires théorique
SELECT SUM(enrollments * price) FROM courses;


-- display number of courses in any level 
SELECT level, COUNT(*) FROM courses WHERE level = 'debutant' GROUP BY level ;
SELECT level, COUNT(*) FROM courses WHERE level = 'intermediaire' GROUP BY level ;
SELECT level, COUNT(*) FROM courses GROUP BY level;

-- display all enrollments of any trainer
SELECT SUM(enrollments) , trainer FROM courses GROUP BY trainer ORDER BY SUM(enrollments) DESC;

-- display all trainer who have 3 or more courses
SELECT COUNT(*) , trainer FROM courses WHERE status = 'published' GROUP BY trainer HAVING COUNT(*) >= 3;