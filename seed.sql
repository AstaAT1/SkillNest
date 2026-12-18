USE skillnest;
-- Insert 6 categories
INSERT INTO categories (name , description)
VALUES ('Web Development','Web application development') ,
 ('Artificial Intelligence' , 'Machine learning and intelligent systems') ,
  ('Cybersecurity' , 'Network security and data protection')
 , ('Data Science' , 'Data analysis and statistical modeling')
  , ('DevOps' , 'Automation and application deployment')
   , ('Cloud Computing' , 'Cloud infrastructure and services');

-- Insert 25 courses
INSERT INTO courses (
    category_id, title, description, trainer, level,
    language, duration_hours, price, rating,
    enrollments, status, published_at
)
VALUES
    -- Web Development
    (1, 'JavaScript Fundamentals', 'Learn JavaScript from scratch', 'Achraf Chaoub', 'debutant', 'fr', 20, 150.00, 4.5, 35, 'published', '2026-10-15'),
    (1, 'HTML and CSS', 'Build responsive websites', 'Achraf Chaoub', 'debutant', 'ar', 15, 0, 4.2, 80, 'published', '2026-09-10'),
    (1, 'React Development', 'Build modern web applications', 'Achraf Chaoub', 'intermediaire', 'en', 30, 250.00, 4.8, 45, 'published', '2026-11-05'),
    (1, 'Advanced JavaScript', 'Master advanced JavaScript concepts', 'Youssef Amrani', 'avance', 'fr', 35, 350.00, 4.7, 28, 'published', '2026-08-20'),
    (1, 'PHP Backend Development', 'Create backend applications with PHP', 'Youssef Amrani', 'intermediaire', 'fr', 25, 200.00, NULL, 0, 'draft', NULL),

    -- Artificial Intelligence
    (2, 'Introduction to AI', 'Discover artificial intelligence', 'Sara Bennani', 'debutant', 'fr', 12, 0, 4.6, 120, 'published', '2026-07-12'),
    (2, 'Machine Learning', 'Build machine learning models', 'Sara Bennani', 'intermediaire', 'en', 40, 300.00, 4.8, 65, 'published', '2026-09-18'),
    (2, 'Deep Learning', 'Learn artificial neural networks', 'Sara Bennani', 'avance', 'en', 50, 450.00, 4.9, 40, 'published', '2026-10-22'),
    (2, 'Natural Language Processing', 'Process and understand human language', 'Omar Alami', 'avance', 'en', 45, 400.00, NULL, 0, 'draft', NULL),

    -- Cybersecurity
    (3, 'Cybersecurity Fundamentals', 'Discover basic security concepts', 'Hamza Idrissi', 'debutant', 'ar', 15, 0, 4.3, 90, 'published', '2026-08-15'),
    (3, 'Network Security', 'Protect computer networks', 'Hamza Idrissi', 'intermediaire', 'fr', 30, 220.00, 4.6, 45, 'published', '2026-10-10'),
    (3, 'Web Application Security', 'Understand web security risks', 'Hamza Idrissi', 'avance', 'en', 40, 400.00, 4.8, 32, 'published', '2026-11-12'),
    (3, 'Security Auditing', 'Learn security assessment methods', 'Omar Alami', 'avance', 'fr', 35, 350.00, NULL, 0, 'draft', NULL),

    -- Data Science
    (4, 'Python for Data Science', 'Analyze data using Python', 'Salma Alaoui', 'debutant', 'fr', 20, 0, 4.5, 110, 'published', '2026-07-25'),
    (4, 'Data Visualization', 'Create useful data visualizations', 'Salma Alaoui', 'intermediaire', 'en', 25, 180.00, 4.4, 50, 'published', '2026-09-08'),
    (4, 'Statistics for Data Science', 'Understand statistical methods', 'Salma Alaoui', 'intermediaire', 'ar', 30, 250.00, 4.7, 42, 'published', '2026-10-17'),
    (4, 'Advanced Data Analytics', 'Explore advanced data analysis', 'Imane Tahiri', 'avance', 'en', 45, 380.00, NULL, 0, 'draft', NULL),

    -- DevOps
    (5, 'Docker Fundamentals', 'Learn images and containers', 'Mehdi Tazi', 'debutant', 'fr', 15, 0, 4.8, 95, 'published', '2026-08-05'),
    (5, 'Git and GitHub', 'Master version control', 'Mehdi Tazi', 'debutant', 'ar', 12, 100.00, 4.6, 85, 'published', '2026-09-15'),
    (5, 'CI CD Pipelines', 'Automate application deployment', 'Mehdi Tazi', 'intermediaire', 'en', 30, 280.00, 4.7, 38, 'published', '2026-11-10'),
    (5, 'Kubernetes Essentials', 'Manage containerized applications', 'Imane Tahiri', 'avance', 'en', 40, 450.00, 4.9, 30, 'published', '2026-12-01'),

    -- Cloud Computing
    (6, 'Cloud Computing Basics', 'Discover cloud computing concepts', 'Nadia Karim', 'debutant', 'fr', 10, 0, 4.3, 75, 'published', '2026-07-20'),
    (6, 'AWS Fundamentals', 'Learn cloud services on AWS', 'Nadia Karim', 'intermediaire', 'en', 30, 250.00, 4.5, 48, 'published', '2026-09-22'),
    (6, 'Cloud Architecture', 'Design scalable cloud systems', 'Nadia Karim', 'avance', 'en', 45, 500.00, 4.8, 25, 'published', '2026-11-25'),
    (6, 'Cloud Database Management', 'Manage databases in the cloud', 'Imane Tahiri', 'intermediaire', 'fr', 25, 200.00, 4.2, 36, 'published', '2026-12-05');