# SkillNest

## Overview

SkillNest is a relational database project for an online learning platform, developed as part of Sprint 4 at YouCode.

The project focuses on database design, SQL queries, CRUD operations, data integrity, and statistical analysis.

## Technologies

- MySQL 8.4
- Docker
- SQL
- Git & GitHub

## Database Structure

The `skillnest` database contains two tables:

- `categories`: stores course categories.
- `courses`: stores course information, trainers, prices, ratings, enrollments, and publication status.

**Relationship:** One-to-many (1:N) between categories and courses.

**Data types:** INT, VARCHAR, TEXT, ENUM, DECIMAL, and DATE.

**Constraints:** PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, CHECK, and DEFAULT.

## Project Structure

```text
SkillNest/
├── schema.sql
├── seed.sql
├── crud.sql
├── queries.sql
├── SkillNest-ERD.png
├── captures/
└── README.md
```

- `schema.sql`: database and table creation.
- `seed.sql`: sample data insertion.
- `crud.sql`: CRUD operations and constraint tests.
- `queries.sql`: filtering, sorting, and statistical queries.
- `captures/`: terminal screenshots.

## Getting Started

### Create the MySQL container

```bash
sudo docker run --name skillnest-db \
-e MYSQL_ROOT_PASSWORD=root \
-p 3306:3306 \
-v skillnest_data:/var/lib/mysql \
-d mysql:8.4
```

### Run the SQL scripts

Execute the scripts in the following order:

```bash
sudo docker exec -i skillnest-db mysql -u root -proot < schema.sql
sudo docker exec -i skillnest-db mysql -u root -proot < seed.sql
sudo docker exec -i skillnest-db mysql -u root -proot < crud.sql
sudo docker exec -i skillnest-db mysql -u root -proot < queries.sql
```

### Connect to MySQL

```bash
sudo docker exec -it skillnest-db mysql -u root -proot
```

## Author

Mohammed Mobariki — YouCode, Safi Campus.
