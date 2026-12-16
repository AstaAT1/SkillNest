USE skillnest;

INSERT INTO
    courses (
        category_id,
        title,
        description,
        trainer,
        level,
        duration_hours,
        price
    )

VALUES  (1, 'TypeScript Fundamentals', 'Learn TypeScript from scratch', 'Achraf Chaoub', 'debutant',  0, 180.00);

-- display a new course/
SELECT * FROM courses WHERE title = 'TypeScript Fundamentals';

-- display a draft course
SELECT * FROM courses WHERE title = 'PHP Backend Development' AND status = 'draft';

-- update a draft course
UPDATE courses SET status = 'published', published_at = CURRENT_DATE WHERE title = 'PHP Backend Development' AND status = 'draft';

-- verify the published course
SELECT * FROM courses WHERE title = 'PHP Backend Development'

-- Increment course enrollments
SELECT * FROM courses WHERE id = 1;

UPDATE courses SET enrollments = enrollments + 1 WHERE id = 1;


-- 4. Reduce Web Development course prices by 20%
SELECT title, price FROM courses WHERE category_id = 1;

UPDATE courses SET price = price * 0.80 WHERE category_id = 1;


-- 5. Delete a course
SELECT * FROM courses WHERE id = 2;

DELETE FROM courses WHERE id = 2;

-- Verify the deleted course
SELECT * FROM courses WHERE id = 2;