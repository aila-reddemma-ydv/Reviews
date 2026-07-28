USE LMS;
INSERT INTO Users (name, email)
VALUES
('Aila', 'aila@gmail.com'),
('Rahul', 'rahul@gmail.com'),
('Priya', 'priya@gmail.com'),
('Kiran', 'kiran@gmail.com'),
('Sneha', 'sneha@gmail.com');

INSERT INTO Courses(course_id,title, instructor) VALUES(1,'Python Programming', 'John'),(2,'MySQL', 'David'),(3,'Java', 'Smith'),(4,'Data Structures', 'Alice');

INSERT INTO Lessons (course_id, lesson_name)
VALUES
(1, 'Variables'),
(1, 'Loops'),
(1, 'Functions'),
(2, 'DDL Commands'),
(NULL, 'Joins'),
(3, 'OOP Concepts'),
(4, 'Arrays'),
(4, 'Linked Lists');

INSERT INTO Enrollments (user_id, course_id, enrolled_date)
VALUES
(1,1,'2026-07-01'),
(1,2,'2026-07-02'),
(2,1,'2026-07-03'),
(3,3,'2026-07-04'),
(4,NULL,'2026-07-05'),
(5,4,'2026-07-06');

INSERT INTO User_Activity (user_id, lesson_id, completed)
VALUES
(1,1,'Yes'),
(1,2,'Yes'),
(1,3,'No'),
(2,1,'Yes'),
(2,2,'No'),
(3,6,'Yes'),
(4,4,'Yes'),
(5,8,'No');

INSERT INTO Assessments (course_id, title)
VALUES
(1,'Python Quiz'),
(1,'Python Final Exam'),
(2,'SQL Quiz'),
(3,'Java Test'),
(4,'DSA Assessment');

INSERT INTO Assessment_Submissions (assessment_id, user_id, score)
VALUES
(1,1,90),
(2,1,85),
(1,2,75),
(3,4,88),
(4,3,92),
(5,5,80);

SELECT * FROM Users;

SELECT * FROM Courses;

SELECT * FROM Lessons;

SELECT * FROM Enrollments;

SELECT * FROM User_Activity;

SELECT * FROM Assessments;

SELECT * FROM Assessment_Submissions;

#Section 1: Intermediate SQL Queries

#1.​ List all users who are enrolled in more than three courses.​
SELECT u.user_id,
       u.name,
       COUNT(e.course_id) AS total_courses
FROM Users u
JOIN Enrollments e
ON u.user_id = e.user_id
GROUP BY u.user_id, u.name
HAVING COUNT(e.course_id) > 3;

#2.​ Find courses that currently have no enrollments.​

SELECT c.course_id,
       c.title
FROM Courses c
LEFT JOIN Enrollments e
ON c.course_id = e.course_id
WHERE e.course_id IS NULL;

#3.​ Display each course along with the total number of enrolled users.​

SELECT c.course_id,
       c.title,
       COUNT(e.user_id) AS total_students
FROM Courses c
LEFT JOIN Enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.title;
#4.​ Identify users who enrolled in a course but never accessed any lesson.​

SELECT DISTINCT u.user_id,
       u.name
FROM Users u
JOIN Enrollments e
ON u.user_id = e.user_id
LEFT JOIN User_Activity ua
ON u.user_id = ua.user_id
WHERE ua.user_id IS NULL;

#5.​ Fetch lessons that have never been accessed by any user.​

SELECT l.lesson_id,
       l.lesson_name
FROM Lessons l
LEFT JOIN User_Activity ua
ON l.lesson_id = ua.lesson_id
WHERE ua.lesson_id IS NULL;
#6.​ Show the last activity timestamp for each user.​

ALTER TABLE User_Activity
ADD activity_timestamp DATETIME;
SELECT u.user_id,
       u.name,
       MAX(ua.activity_timestamp) AS last_activity
FROM Users u
LEFT JOIN User_Activity ua
ON u.user_id = ua.user_id
GROUP BY u.user_id, u.name;

#7.​ List users who submitted an assessment but scored less than 50 percent of the
#maximum score.​
ALTER TABLE Assessments
ADD max_score INT DEFAULT 100;
SELECT u.user_id,
       u.name,
       a.title,
       s.score
FROM Users u
JOIN Assessment_Submissions s
ON u.user_id = s.user_id
JOIN Assessments a
ON s.assessment_id = a.assessment_id
WHERE s.score < (a.max_score * 0.5);
#8.​ Find assessments that have not received any submissions.​

SELECT a.assessment_id,
       a.title
FROM Assessments a
LEFT JOIN Assessment_Submissions s
ON a.assessment_id = s.assessment_id
WHERE s.assessment_id IS NULL;

#9.​ Display the highest score achieved for each assessment.​

SELECT a.assessment_id,
       a.title,
       MAX(s.score) AS highest_score
FROM Assessments a
LEFT JOIN Assessment_Submissions s
ON a.assessment_id = s.assessment_id
GROUP BY a.assessment_id, a.title;
#10.​Identify users who are enrolled in a course but have an inactive enrollment status.​


SELECT u.user_id,
       u.name,
       c.title
FROM Users u
JOIN Enrollments e
ON u.user_id = e.user_id
JOIN Courses c
ON e.course_id = c.course_id
WHERE e.status = 'Inactive';

#Section-02
/*
11. For each course, calculate:
   - Total number of enrolled users
   - Total number of lessons
   - Average lesson duration*/

SELECT
    c.course_id,
    c.title,
    COUNT(DISTINCT e.user_id) AS total_enrolled_users,
    COUNT(DISTINCT l.lesson_id) AS total_lessons,
    AVG(l.duration) AS average_lesson_duration
FROM Courses c
LEFT JOIN Enrollments e
    ON c.course_id = e.course_id
LEFT JOIN Lessons l
    ON c.course_id = l.course_id
GROUP BY c.course_id, c.title;


/*
12. Identify the top three most active users based on
    total activity count.
*/

SELECT
    u.user_id,
    u.name,
    COUNT(ua.activity_id) AS total_activity
FROM Users u
JOIN User_Activity ua
    ON u.user_id = ua.user_id
GROUP BY u.user_id, u.name
ORDER BY total_activity DESC
LIMIT 3;


/*
13. Calculate course completion percentage per user
    based on lesson activity.
*/

SELECT
    u.user_id,
    u.name,
    c.course_id,
    c.title,
    ROUND(
        (COUNT(DISTINCT ua.lesson_id) * 100.0) /
        COUNT(DISTINCT l.lesson_id),2
    ) AS completion_percentage
FROM Users u
JOIN Enrollments e
    ON u.user_id = e.user_id
JOIN Courses c
    ON e.course_id = c.course_id
JOIN Lessons l
    ON c.course_id = l.course_id
LEFT JOIN User_Activity ua
    ON ua.user_id = u.user_id
   AND ua.lesson_id = l.lesson_id
GROUP BY u.user_id,u.name,c.course_id,c.title;


/*
14. Find users whose average assessment score is higher
    than the course average.
*/

SELECT
    u.user_id,
    u.name,
    c.title,
    AVG(s.score) AS user_average
FROM Users u
JOIN Assessment_Submissions s
    ON u.user_id = s.user_id
JOIN Assessments a
    ON s.assessment_id = a.assessment_id
JOIN Courses c
    ON a.course_id = c.course_id
GROUP BY u.user_id,u.name,c.course_id,c.title
HAVING AVG(s.score) >
(
    SELECT AVG(s2.score)
    FROM Assessment_Submissions s2
    JOIN Assessments a2
        ON s2.assessment_id=a2.assessment_id
    WHERE a2.course_id=c.course_id
);


/*
15. List courses where lessons are frequently accessed
    but assessments are never attempted.
*/

SELECT DISTINCT
    c.course_id,
    c.title
FROM Courses c
JOIN Lessons l
    ON c.course_id=l.course_id
JOIN User_Activity ua
    ON l.lesson_id=ua.lesson_id
LEFT JOIN Assessments a
    ON c.course_id=a.course_id
LEFT JOIN Assessment_Submissions s
    ON a.assessment_id=s.assessment_id
WHERE s.submission_id IS NULL;


/*
16. Rank users within each course based on their total
    assessment score.*/

SELECT
    c.title,
    u.user_id,
    u.name,
    SUM(s.score) AS total_score,
    RANK() OVER(
        PARTITION BY c.course_id
        ORDER BY SUM(s.score) DESC
    ) AS user_rank
FROM Users u
JOIN Assessment_Submissions s
    ON u.user_id=s.user_id
JOIN Assessments a
    ON s.assessment_id=a.assessment_id
JOIN Courses c
    ON a.course_id=c.course_id
GROUP BY c.course_id,c.title,u.user_id,u.name;


/*
17. Identify the first lesson accessed by each user
    for every course.
*/

SELECT
    u.user_id,
    u.name,
    c.title,
    MIN(ua.activity_timestamp) AS first_access
FROM Users u
JOIN User_Activity ua
    ON u.user_id=ua.user_id
JOIN Lessons l
    ON ua.lesson_id=l.lesson_id
JOIN Courses c
    ON l.course_id=c.course_id
GROUP BY u.user_id,u.name,c.course_id,c.title;


/*
18. Find users with activity recorded on at least
    five consecutive days.
*/

SELECT
    user_id
FROM User_Activity
GROUP BY user_id
HAVING COUNT(DISTINCT DATE(activity_timestamp)) >= 5;


/*
19. Retrieve users who enrolled in a course but never
    submitted any assessment.
*/

SELECT DISTINCT
    u.user_id,
    u.name
FROM Users u
JOIN Enrollments e
    ON u.user_id=e.user_id
LEFT JOIN Assessment_Submissions s
    ON u.user_id=s.user_id
WHERE s.user_id IS NULL;


/*
20. List courses where every enrolled user has submitted
    at least one assessment.
*/

SELECT
    c.course_id,
    c.title
FROM Courses c
JOIN Enrollments e
    ON c.course_id=e.course_id
LEFT JOIN Assessments a
    ON c.course_id=a.course_id
LEFT JOIN Assessment_Submissions s
    ON a.assessment_id=s.assessment_id
   AND e.user_id=s.user_id
GROUP BY c.course_id,c.title
HAVING COUNT(DISTINCT e.user_id)=COUNT(DISTINCT s.user_id);

#SECTION 3 : PERFORMANCE AND OPTIMIZATION

/*
21. Suggest appropriate indexes for improving performance of:
   a) Course Dashboards
   b) User Activity Analytics
*/

-- Index for Course Dashboard Queries
CREATE INDEX idx_enrollment_course
ON Enrollments(course_id);

CREATE INDEX idx_lessons_course
ON Lessons(course_id);

CREATE INDEX idx_assessment_course
ON Assessments(course_id);

-- Index for User Activity Analytics
CREATE INDEX idx_activity_user
ON User_Activity(user_id);

CREATE INDEX idx_activity_lesson
ON User_Activity(lesson_id);

CREATE INDEX idx_activity_time
ON User_Activity(activity_timestamp);



/*
22. Identify potential performance bottlenecks in queries
    involving User_Activity.
*/

-- Bottleneck 1 : Full Table Scan

SELECT *
FROM User_Activity;

-- Problem:
-- Reads every row in the table.
-- Slow when millions of records exist.



-- Bottleneck 2 : JOIN without Index

SELECT *
FROM Users u
JOIN User_Activity ua
ON u.user_id = ua.user_id;

-- Problem:
-- If user_id is not indexed, MySQL scans the whole table.



-- Bottleneck 3 : Aggregate Function

SELECT
user_id,
COUNT(*) AS Total_Activities
FROM User_Activity
GROUP BY user_id;

-- Problem:
-- GROUP BY becomes expensive on huge tables.



-- Bottleneck 4 : Sorting

SELECT *
FROM User_Activity
ORDER BY activity_timestamp DESC;

-- Problem:
-- Sorting millions of rows requires more CPU and memory.



-- Bottleneck 5 : Date Filtering

SELECT *
FROM User_Activity
WHERE activity_timestamp
BETWEEN '2026-07-01'
AND '2026-07-31';

-- Problem:
-- Without an index on activity_timestamp,
-- MySQL performs a full table scan.



/*
23. Explain how you would optimize queries when the
    User_Activity table grows to millions of rows.
*/

-- Create Indexes

CREATE INDEX idx_user
ON User_Activity(user_id);

CREATE INDEX idx_time
ON User_Activity(activity_timestamp);



-- Avoid SELECT *

SELECT
user_id,
lesson_id
FROM User_Activity;



-- Filter Records Early

SELECT *
FROM User_Activity
WHERE activity_timestamp >= '2026-07-01';



-- Use LIMIT

SELECT *
FROM User_Activity
ORDER BY activity_timestamp DESC
LIMIT 20;



-- Use EXPLAIN to analyse query performance

EXPLAIN
SELECT *
FROM User_Activity
WHERE user_id = 1;



/*
24. Describe scenarios where materialized views would be
    useful for this schema.
*/

-- NOTE:
-- MySQL does not support Materialized Views directly.
-- Instead, create a summary table and refresh it periodically.


-- Example : Student Progress Summary

CREATE TABLE Student_Progress AS

SELECT
user_id,
COUNT(*) AS lessons_completed
FROM User_Activity
GROUP BY user_id;



-- Example : Course Statistics Summary

CREATE TABLE Course_Statistics AS

SELECT
c.course_id,
c.title,
COUNT(DISTINCT e.user_id) AS total_students,
COUNT(DISTINCT l.lesson_id) AS total_lessons
FROM Courses c
LEFT JOIN Enrollments e
ON c.course_id=e.course_id
LEFT JOIN Lessons l
ON c.course_id=l.course_id
GROUP BY c.course_id,c.title;



/*
25. Explain how partitioning could be applied to
    User_Activity.
*/

-- Example : Partition by Year

CREATE TABLE User_Activity_Partition
(
    activity_id INT,
    user_id INT,
    lesson_id INT,
    activity_timestamp DATE
)
PARTITION BY RANGE(YEAR(activity_timestamp))
(
    PARTITION p2025 VALUES LESS THAN (2026),
    PARTITION p2026 VALUES LESS THAN (2027),
    PARTITION p2027 VALUES LESS THAN (2028),
    PARTITION pmax VALUES LESS THAN MAXVALUE
);

/*
SECTION 4 : DATA INTEGRITY AND CONSTRAINTS
*/


/*
26. Propose constraints to ensure a user cannot submit
    the same assessment more than once.
*/

-- Add a UNIQUE constraint on (user_id, assessment_id)

ALTER TABLE Assessment_Submissions
ADD CONSTRAINT uq_user_assessment
UNIQUE(user_id, assessment_id);

-- Result:
-- A user can submit an assessment only once.



/*
27. Ensure that assessment scores do not exceed the
    defined maximum score.
*/

-- Add a CHECK constraint

ALTER TABLE Assessment_Submissions
ADD CONSTRAINT chk_score
CHECK(score >= 0 AND score <= 100);

-- If max_score is stored in Assessments table,
-- this validation is generally enforced using a
-- TRIGGER because CHECK constraints cannot compare
-- values across different tables.


/*
28. Prevent users from enrolling in courses that have
    no lessons.
*/

-- Create a BEFORE INSERT Trigger

DELIMITER $$

CREATE TRIGGER trg_check_lessons
BEFORE INSERT ON Enrollments
FOR EACH ROW
BEGIN
    DECLARE lesson_count INT;

    SELECT COUNT(*)
    INTO lesson_count
    FROM Lessons
    WHERE course_id = NEW.course_id;

    IF lesson_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Enrollment not allowed. Course has no lessons.';
    END IF;
END$$

DELIMITER ;



/*
29. Ensure that only instructors can create courses.
*/

-- Assume Users table has a role column.

ALTER TABLE Users
ADD role VARCHAR(20);

UPDATE Users
SET role = 'Student';

UPDATE Users
SET role = 'Instructor'
WHERE user_id = 1;

-- Create Trigger

DELIMITER $$

CREATE TRIGGER trg_only_instructor
BEFORE INSERT ON Courses
FOR EACH ROW
BEGIN
    DECLARE total INT;

    SELECT COUNT(*)
    INTO total
    FROM Users
    WHERE user_id = NEW.instructor_id
    AND role = 'Instructor';

    IF total = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Only instructors can create courses.';
    END IF;
END$$

DELIMITER ;



/*
30. Describe a safe strategy for deleting courses while
    preserving historical data.
*/

-- Option 1 : Soft Delete (Recommended)

ALTER TABLE Courses
ADD is_deleted BOOLEAN DEFAULT FALSE;

-- Instead of deleting

UPDATE Courses
SET is_deleted = TRUE
WHERE course_id = 2;

/*
SECTION 5 : TRANSACTIONS AND CONCURRENCY
*/


/*
31. Design a transaction flow for enrolling a user into a course.
*/

START TRANSACTION;

INSERT INTO Enrollments(user_id, course_id, enrolled_date, status)
VALUES(1,2,CURDATE(),'Active');

COMMIT;

-- If any error occurs

ROLLBACK;



/*
32. Explain how to handle concurrent assessment submissions safely.
*/

START TRANSACTION;

SELECT *
FROM Assessment_Submissions
WHERE user_id = 1
AND assessment_id = 2
FOR UPDATE;

INSERT INTO Assessment_Submissions(user_id, assessment_id, score)
VALUES(1,2,85);

COMMIT;

-- If another transaction is using the same record,
-- MySQL waits until the first transaction finishes.



/*
33. Describe how partial failures should be handled during
assessment submission.
*/

START TRANSACTION;

INSERT INTO Assessment_Submissions(user_id, assessment_id, score)
VALUES(2,3,92);

UPDATE User_Activity
SET completed='Yes'
WHERE user_id=2
AND lesson_id=6;

COMMIT;

-- If any statement fails

ROLLBACK;



/*
34. Recommend suitable transaction isolation levels for
enrollments and submissions.
*/

SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

INSERT INTO Enrollments(user_id,course_id,enrolled_date,status)
VALUES(3,4,CURDATE(),'Active');

COMMIT;


SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

START TRANSACTION;

INSERT INTO Assessment_Submissions(user_id,assessment_id,score)
VALUES(3,4,90);

COMMIT;



/*
35. Explain how phantom reads could affect analytics
queries and how to prevent them.
*/

SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

START TRANSACTION;

SELECT COUNT(*)
FROM User_Activity
WHERE activity_timestamp >= '2026-07-01';

COMMIT;

/*
36. Propose schema changes to support course completion
certificates.
*/

CREATE TABLE Certificates
(
    certificate_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    course_id INT,
    certificate_no VARCHAR(100) UNIQUE,
    issue_date DATE,
    FOREIGN KEY(user_id) REFERENCES Users(user_id),
    FOREIGN KEY(course_id) REFERENCES Courses(course_id)
);



/*
37. Describe how you would track video progress
efficiently at scale.
*/

CREATE TABLE Video_Progress
(
    progress_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    lesson_id INT,
    watch_time INT,
    total_duration INT,
    completion_percentage DECIMAL(5,2),
    last_watched DATETIME,
    FOREIGN KEY(user_id) REFERENCES Users(user_id),
    FOREIGN KEY(lesson_id) REFERENCES Lessons(lesson_id)
);

CREATE INDEX idx_video_user
ON Video_Progress(user_id);

CREATE INDEX idx_video_lesson
ON Video_Progress(lesson_id);



/*
38. Discuss normalization versus denormalization trade-offs
for user activity data.
*/

-- Normalized Design
-- Separate tables:
-- Users
-- Courses
-- Lessons
-- User_Activity

-- Advantages:
-- No duplicate data
-- Better data integrity
-- Easier updates

-- Disadvantages:
-- More JOIN operations
-- Slightly slower reporting



-- Denormalized Design
-- Store frequently used data together.

CREATE TABLE User_Activity_Report
(
    activity_id INT,
    user_name VARCHAR(100),
    course_name VARCHAR(100),
    lesson_name VARCHAR(100),
    completed VARCHAR(20)
);

-- Advantages:
-- Faster dashboard queries
-- Fewer JOINs

-- Disadvantages:
-- Data duplication
-- More storage
-- Harder to maintain consistency



/*
39. Design a reporting-friendly schema for analytics
dashboards.
*/

CREATE TABLE Course_Dashboard
(
    course_id INT PRIMARY KEY,
    total_students INT,
    total_lessons INT,
    completed_lessons INT,
    average_score DECIMAL(5,2),
    last_updated DATETIME
);

CREATE TABLE User_Dashboard
(
    user_id INT PRIMARY KEY,
    completed_courses INT,
    completed_lessons INT,
    average_score DECIMAL(5,2),
    last_activity DATETIME
);



/*
40. Explain how this schema should evolve to support
millions of users.
*/

CREATE INDEX idx_users_email
ON Users(email);

CREATE INDEX idx_enrollment_user
ON Enrollments(user_id);

CREATE INDEX idx_submission_user
ON Assessment_Submissions(user_id);

CREATE INDEX idx_submission_assessment
ON Assessment_Submissions(assessment_id);

CREATE INDEX idx_activity_timestamp
ON User_Activity(activity_timestamp);


