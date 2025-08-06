CREATE TABLE instructors (instructor_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(100),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);
CREATE TABLE users (user_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    user_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
CREATE TABLE completions (
    completion_id INT PRIMARY KEY,
    user_id INT,
    course_id INT,
    completion_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
CREATE INDEX idx_course_id ON completions(course_id);
CREATE INDEX idx_user_id ON completions(user_id);
CREATE INDEX idx_completion_date ON completions(completion_date);
EXPLAIN SELECT * FROM completions WHERE course_id = 101;
SELECT user_id FROM completions GROUP BY user_id HAVING COUNT(course_id) > 3;
CREATE TABLE course_leaderboard AS
SELECT c.course_id, c.title, COUNT(cm.user_id) AS completions
FROM courses c JOIN completions cm ON c.course_id = cm.course_id
GROUP BY c.course_id;
SELECT * FROM course_leaderboard ORDER BY completions DESC LIMIT 5;
