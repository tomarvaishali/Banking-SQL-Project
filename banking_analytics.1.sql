USE banking_analytics;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    phone_number VARCHAR(15),
    kyc_status VARCHAR(20)
);

CREATE TABLE branches (
    branch_id INT PRIMARY KEY AUTO_INCREMENT,
    branch_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE accounts (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    branch_id INT,
    account_type VARCHAR(30),
    account_balance DECIMAL(12,2),
    opening_date DATE,

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    FOREIGN KEY (branch_id)
    REFERENCES branches(branch_id)
);

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    transaction_type VARCHAR(20),
    transaction_amount DECIMAL(12,2),
    transaction_date DATETIME,
    transaction_status VARCHAR(20),

    FOREIGN KEY (account_id)
    REFERENCES accounts(account_id)
);

CREATE TABLE fraud_alerts (
    alert_id INT PRIMARY KEY AUTO_INCREMENT,
    transaction_id INT,
    alert_reason VARCHAR(100),

    FOREIGN KEY (transaction_id)
    REFERENCES transactions(transaction_id)
);

INSERT INTO branches (branch_name, city)
VALUES
('Connaught Place Branch', 'Delhi'),
('MG Road Branch', 'Gurgaon'),
('Bandra Branch', 'Mumbai');

INSERT INTO customers (customer_name, city, phone_number, kyc_status)
VALUES
('Amit Sharma', 'Delhi', '9876543210', 'Completed'),
('Priya Verma', 'Noida', '9876543211', 'Completed'),
('Rahul Mehta', 'Mumbai', '9876543212', 'Pending'),
('Sneha Kapoor', 'Gurgaon', '9876543213', 'Completed'),
('Arjun Singh', 'Delhi', '9876543214', 'Pending');

INSERT INTO accounts (
    customer_id,
    branch_id,
    account_type,
    account_balance,
    opening_date
)
VALUES
(1, 1, 'Savings', 85000.00, '2023-01-15'),
(2, 1, 'Current', 150000.00, '2022-08-20'),
(3, 3, 'Savings', 45000.00, '2024-02-10'),
(4, 2, 'Savings', 98000.00, '2021-12-01'),
(5, 1, 'Current', 250000.00, '2020-06-18');

INSERT INTO transactions (
    account_id,
    transaction_type,
    transaction_amount,
    transaction_date,
    transaction_status
)
VALUES
(1, 'Deposit', 10000.00, '2026-05-01 10:30:00', 'Success'),

(1, 'Withdrawal', 5000.00, '2026-05-02 12:00:00', 'Success'),

(2, 'UPI', 2500.00, '2026-05-03 14:15:00', 'Failed'),

(3, 'NEFT', 75000.00, '2026-05-04 16:45:00', 'Success'),

(4, 'Withdrawal', 120000.00, '2026-05-05 11:20:00', 'Success'),

(5, 'RTGS', 300000.00, '2026-05-06 09:10:00', 'Success');

INSERT INTO fraud_alerts (
    transaction_id,
    alert_reason
)
VALUES
(5, 'High withdrawal amount'),
(6, 'High value RTGS transaction');

