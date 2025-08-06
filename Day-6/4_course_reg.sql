CREATE TABLE departments (department_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE faculty (faculty_id INT PRIMARY KEY, name VARCHAR(100), department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id));
CREATE TABLE students (student_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    name VARCHAR(100),
    department_id INT,
    faculty_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (faculty_id) REFERENCES faculty(faculty_id)
);
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    grade FLOAT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
CREATE INDEX idx_student_id ON enrollments(student_id);
CREATE INDEX idx_course_id ON enrollments(course_id);
CREATE INDEX idx_faculty_id ON courses(faculty_id);
EXPLAIN SELECT * FROM enrollments JOIN courses USING(course_id) WHERE grade > 80;
SELECT student_id FROM enrollments GROUP BY student_id HAVING COUNT(course_id) > 3;
CREATE TABLE student_performance_summary AS
SELECT e.student_id, AVG(grade) AS avg_grade, COUNT(course_id) AS total_courses
FROM enrollments e GROUP BY e.student_id;
SELECT * FROM courses LIMIT 10 OFFSET 0;
