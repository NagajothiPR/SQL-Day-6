CREATE TABLE plans (plan_id INT PRIMARY KEY, name VARCHAR(100), price DECIMAL(10,2));
CREATE TABLE trainers (trainer_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE members (
    member_id INT PRIMARY KEY,
    name VARCHAR(100),
    plan_id INT,
    trainer_id INT,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id),
    FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id)
);
CREATE TABLE sessions (
    session_id INT PRIMARY KEY,
    member_id INT,
    trainer_id INT,
    session_date DATE,
    FOREIGN KEY (member_id) REFERENCES members(member_id),
    FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id)
);
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    member_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);
CREATE INDEX idx_session_date ON sessions(session_date);
CREATE INDEX idx_member_id ON sessions(member_id);
CREATE INDEX idx_trainer_id ON sessions(trainer_id);
EXPLAIN SELECT * FROM sessions WHERE trainer_id = 5;
SELECT member_id, COUNT(*) AS attendance_count
FROM sessions GROUP BY member_id ORDER BY attendance_count DESC LIMIT 5;
CREATE TABLE trainer_session_summary AS
SELECT trainer_id, COUNT(*) AS total_sessions
FROM sessions GROUP BY trainer_id;
