CREATE TABLE authors (author_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE genres (genre_id INT PRIMARY KEY, name VARCHAR(50));
CREATE TABLE publishers (publisher_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(200),
    author_id INT,
    genre_id INT,
    publisher_id INT,
    FOREIGN KEY (author_id) REFERENCES authors(author_id),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id),
    FOREIGN KEY (publisher_id) REFERENCES publishers(publisher_id)
);
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    book_id INT,
    sale_date DATE,
    quantity INT,
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);
CREATE INDEX idx_book_id ON books(book_id);
CREATE INDEX idx_title ON books(title);
CREATE INDEX idx_author_id ON books(author_id);
EXPLAIN SELECT * FROM books WHERE title LIKE 'Harry%' AND author_id = 1;
SELECT b.title, a.name, g.name, p.name FROM books b
JOIN authors a ON b.author_id = a.author_id
JOIN genres g ON b.genre_id = g.genre_id
JOIN publishers p ON b.publisher_id = p.publisher_id;
CREATE TABLE monthly_book_sales AS
SELECT book_id, DATE_FORMAT(sale_date, '%Y-%m') AS sale_month, SUM(quantity) AS total_sold
FROM sales GROUP BY book_id, sale_month;
SELECT * FROM monthly_book_sales ORDER BY total_sold DESC LIMIT 10 OFFSET 0;
