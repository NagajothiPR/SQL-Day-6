CREATE TABLE genres (genre_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(100),
    genre_id INT,
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);
CREATE TABLE users (user_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE watch_history (
    history_id INT PRIMARY KEY,
    user_id INT,
    movie_id INT,
    watch_date DATE,
    duration_minutes INT,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);
CREATE TABLE subscriptions (
    subscription_id INT PRIMARY KEY,
    user_id INT,
    start_date DATE,
    end_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE INDEX idx_movie_id ON watch_history(movie_id);
CREATE INDEX idx_user_id ON watch_history(user_id);
CREATE INDEX idx_watch_date ON watch_history(watch_date);
EXPLAIN SELECT * FROM watch_history WHERE user_id = 1 ORDER BY watch_date DESC;
SELECT user_id, COUNT(*) AS total_movies FROM watch_history
WHERE watch_date BETWEEN '2025-08-01' AND '2025-08-07'
GROUP BY user_id ORDER BY total_movies DESC;
CREATE TABLE user_engagement_report AS
SELECT user_id, MONTH(watch_date) AS month, SUM(duration_minutes) AS total_minutes
FROM watch_history GROUP BY user_id, MONTH(watch_date);
SELECT m.title, COUNT(*) AS views
FROM watch_history w JOIN movies m ON w.movie_id = m.movie_id
GROUP BY m.movie_id ORDER BY views DESC LIMIT 10;
