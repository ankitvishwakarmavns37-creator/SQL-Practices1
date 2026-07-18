CREATE DATABASE banking_db;
USE banking_db;

##      TABLE 1
CREATE TABLE customers (
 c_id INT PRIMARY KEY AUTO_INCREMENT,
 c_name VARCHAR(100),
 c_email VARCHAR(100) UNIQUE
);

describe customers;

insert into customers (c_name, c_email) values
("Ankit", "ankit9170@gmail.com"),
("Pritam","pritam7080@gmail.com"),
("Sanju", "sanju8384@gmail.com"),
("Karan","karan1234@gmail.com"),
("Niraj", "niraj8318@gmail.com"),
("Teju", "teju9074@gmail.com");

select * from customers;

##     TABLE 2
CREATE TABLE accounts (
 acc_id INT PRIMARY KEY AUTO_INCREMENT,
 c_id INT,
 balance DECIMAL(12,2),
 acc_type VARCHAR(20),
 FOREIGN KEY (c_id) REFERENCES customers(c_id)
);
describe accounts;

INSERT INTO accounts (c_id, balance, acc_type)
VALUES
(1, 50000.00, 'Savings'),
(2, 75000.00, 'Current'),
(3, 120000.00, 'Savings'),
(4, 30000.00, 'Current'),
(5, 95000.00, 'Savings'),
(6, 45000.00, 'Current');

select * from accounts;

##      TABLE 3
CREATE TABLE transactions (
 tra_id INT PRIMARY KEY AUTO_INCREMENT,
 acc_id INT,
 tra_type VARCHAR(10),
 amount DECIMAL(10,2),
 tra_date DATE,
 FOREIGN KEY (acc_id) REFERENCES accounts(acc_id)
);
describe transactions;

INSERT INTO transactions (acc_id, tra_type, amount, tra_date)
VALUES
(18, 'Credit', 10000.00, '2026-07-01'),
(19, 'Debit', 2000.00, '2026-07-02'),
(20, 'Credit', 15000.00, '2026-07-03'),
(21, 'Debit', 5000.00, '2026-07-04'),
(22, 'Credit', 20000.00, '2026-07-05'),
(23, 'Debit', 3000.00, '2026-07-06');

select * from transactions;


## 		TABLE 4
CREATE TABLE loans (
 loan_id INT PRIMARY KEY ,
 c_id INT,
 loan_amount DECIMAL(12,2),
 interest_rate DECIMAL(5,2),
 FOREIGN KEY (c_id) REFERENCES customers(c_id)
);

INSERT INTO loans (loan_id, c_id, loan_amount, interest_rate)
VALUES
(101, 1, 500000.00, 8.50),
(102, 2, 250000.00, 9.00),
(103, 3, 750000.00, 7.75),
(104, 4, 300000.00, 8.25),
(105, 5, 450000.00, 9.50),
(106, 6, 600000.00, 8.00);

select * from loans;


## Basic
## 1. List all customers
select * from customers;

## 2. Show all savings accounts 
select * from accounts where acc_type="savings" ;

## Intermediate
## 3. Find total balance per customer
SELECT
    c.c_id,
    c.c_name,
    SUM(a.balance) AS total_balance
FROM customers c
JOIN accounts a
ON c.c_id = a.c_id
GROUP BY c.c_id, c.c_name;

## 4. Show all transactions for a given account
SELECT * FROM transactions WHERE acc_id = 19;


## Advanced
## 5. Find customers with highest total deposits
SELECT
    c.c_id,
    c.c_name,
    SUM(a.balance) AS total_deposit
FROM customers c
JOIN accounts a
ON c.c_id = a.c_id
GROUP BY c.c_id, c.c_name
ORDER BY total_deposit DESC
LIMIT 1;

## 6. Calculate interest for each loan
SELECT
    loan_id,
    c_id,
    loan_amount,
    interest_rate,
    (loan_amount * interest_rate / 100) AS interest
FROM loans;

## 7. Detect accounts with no transactions  
SELECT
    a.acc_id,
    a.c_id,
    a.balance
FROM accounts a
LEFT JOIN transactions t
ON a.acc_id = t.acc_id
WHERE t.acc_id IS NULL;

## Advanced Logic
## 8. Trigger → Prevent withdrawal if balance < amount
DELIMITER //

CREATE TRIGGER prevent_withdrawal
BEFORE INSERT ON transactions
FOR EACH ROW
BEGIN
    DECLARE current_balance DECIMAL(10,2);

    SELECT balance
    INTO current_balance
    FROM accounts
    WHERE acc_id = NEW.acc_id;

    IF NEW.tra_type = 'Withdrawal'
       AND current_balance < NEW.amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient Balance';
    END IF;
END//

DELIMITER ;

## 9. Procedure → Transfer money between accounts


## 10. View → customer_financial_summary

CREATE VIEW customer_financial_summary AS
SELECT
    c.c_id,
    c.c_name,
    a.acc_id,
    a.balance
FROM customers c
JOIN accounts a
ON c.c_id = a.c_id;

SELECT * FROM customer_financial_summary;