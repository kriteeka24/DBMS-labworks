-- Students table
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    major VARCHAR(100) NOT NULL
);

-- Courses table
CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INTEGER NOT NULL
);

-- Enrollments table (Many-to-Many)
CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    enrollment_date DATE NOT NULL,
    FOREIGN KEY(student_id) REFERENCES students(student_id),
    FOREIGN KEY(course_id) REFERENCES courses(course_id)
);


INSERT INTO students (name, major) VALUES
('Emily Johnson', 'Computer Science'),
('Michael Brown', 'Mathematics'),
('Jessica Davis', 'Physics');


INSERT INTO courses (course_name, credits) VALUES
('Data Structures', 4),
('Calculus I', 3),
('General Physics', 4);


-- Emily Johnson
INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2023-01-10'),
(1, 3, '2023-02-20');

-- Michael Brown
INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES
(2, 1, '2023-03-05'),
(2, 2, '2023-01-15');

-- Jessica Davis
INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES
(3, 3, '2023-02-25');

SELECT
    enrollments.course_id AS CourseID,
    students.name AS Name,
    enrollments.enrollment_date AS EnrollmentDate
FROM enrollments
JOIN students
    ON enrollments.student_id = students.student_id;

SELECT
    students.name AS Name,
    students.major AS Major,
    courses.course_name AS CourseName
FROM enrollments
JOIN students
    ON enrollments.student_id = students.student_id
JOIN courses
    ON enrollments.course_id = courses.course_id;

SELECT
    students.name AS Name,
    courses.course_name AS CourseName,
    enrollments.enrollment_date AS EnrollmentDate
FROM enrollments
JOIN students
    ON enrollments.student_id = students.student_id
JOIN courses
    ON enrollments.course_id = courses.course_id
WHERE students.major = 'Mathematics';












