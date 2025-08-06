CREATE TABLE branches (branch_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE customers (customer_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE accounts (
    account_no INT PRIMARY KEY,
    customer_id INT,
    branch_id INT,
    balance DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);
CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    account_no INT,
    transaction_date DATE,
    amount DECIMAL(10,2),
    type VARCHAR(10),
    FOREIGN KEY (account_no) REFERENCES accounts(account_no)
);
CREATE INDEX idx_account_no ON transactions(account_no);
CREATE INDEX idx_transaction_date ON transactions(transaction_date);
CREATE INDEX idx_branch_id ON accounts(branch_id);
EXPLAIN SELECT * FROM transactions WHERE account_no = 1001 ORDER BY transaction_date DESC;
SELECT account_no, SUM(
  CASE WHEN type = 'credit' THEN amount ELSE -amount END
) AS running_balance FROM transactions GROUP BY account_no;
CREATE VIEW account_statement_view AS
SELECT t.account_no, c.name, t.transaction_date, t.amount, t.type
FROM transactions t JOIN accounts a ON t.account_no = a.account_no
JOIN customers c ON a.customer_id = c.customer_id;
SELECT * FROM transactions WHERE account_no = 1001 ORDER BY transaction_date DESC LIMIT 10;
