SELECT * FROM customers;
SELECT * FROM accounts;
SELECT * FROM transactions;
SELECT * FROM branches;
SELECT * FROM fraud_alerts;

-- # 1. TOP five customers by balance

SELECT a.customer_id ,c.customer_name, a.account_balance 
FROM customers c
JOIN accounts a ON
c.customer_id = a.customer_id
ORDER BY account_balance DESC LIMIT 5;

-- # Detect high value suspicious transaction

SELECT * FROM transactions
WHERE transaction_amount > 100000;

-- # 3. Total transaction amount branch-wise

SELECT b.branch_name,
       SUM(t.transaction_amount) AS total_transaction
FROM branches b
JOIN accounts a
ON b.branch_id = a.branch_id
JOIN transactions t
ON a.account_id = t.account_id
GROUP BY b.branch_name;

-- # 4. Customer + Account Details
SELECT DISTINCT(c.customer_name), a.account_type, a.account_balance
FROM customers c JOIN accounts a
ON c.customer_id = a.customer_id;

# -- 5. Failed Transactions
SELECT * FROM transactions
WHERE transaction_status = 'Failed';

-- # 6. High balance customer
SELECT DISTINCT(c.customer_name), a.account_balance
 FROM customers c JOIN accounts a ON
 c.customer_id = a.customer_id
 ORDER BY account_balance DESC LIMIT 1;
 
--  # 7. Branch-wise Total Balance
SELECT b.branch_name, SUM(a.account_balance) AS total_balance
FROM branches b JOIN accounts a 
ON b.branch_id = a.branch_id
GROUP BY b.branch_name;


-- # 8. Find Top 3 Customers by Account Balance

SELECT customer_name,
       account_balance,
       rank_num
FROM (
    SELECT c.customer_name,
           a.account_balance,
           RANK() OVER (
               ORDER BY a.account_balance DESC
           ) AS rank_num
    FROM customers c
    JOIN accounts a
    ON c.customer_id = a.customer_id
) ranked_customers
WHERE rank_num <= 3;

-- #9. Detect Duplicate Transaction Amounts
WITH duplicate_transaction AS(SELECT transaction_amount,
COUNT(*) AS total_count 
FROM transactions GROUP BY transaction_amount
HAVING COUNT(*) > 1
)
SELECT * FROM duplicate_transaction;

-- # 10. Running Total of Transactions

SELECT transaction_id, account_id,
transaction_amount, transaction_date,
SUM(transaction_amount)
OVER (
PARTITION BY account_id
ORDER BY transaction_date
) AS running_total FROM transactions;

-- # 11. Find Customers with Above Average Balance
SELECT c.customer_id, c.customer_name, 
a.account_balance FROM customers c JOIN accounts a
ON c.customer_id = a.customer_id
WHERE a.account_balance > (SELECT AVG(account_balance) FROM accounts);

-- # 12. Monthly transaction summary
SELECT DATE_FORMAT(transaction_date, '%Y-%m') AS month,
       SUM(transaction_amount)
FROM transactions
GROUP BY month;

-- # 13. Create suspicious transaction view
CREATE VIEW suspicious_transactions AS

SELECT *
FROM transactions
WHERE transaction_amount > 100000;

# 14. Create stored procedure for failed transactions
DELIMITER //

CREATE PROCEDURE failed_transaction()
BEGIN
SELECT * FROM transactions 
WHERE transaction_status ='Failed';
END //

DELIMITER ; 

CALL failed_transaction;


-- # 15. Trigger for high-value transaction alert

CREATE TRIGGER high_value_alert
AFTER INSERT ON transaction FOR EACH ROW

BEGIN
IF NEW.transaction_amount > 100000 THEN
INSERT INTO fraud_alerts (
transaction_id, alert_reason)
VALUES (
        NEW.transaction_id, 'High Value Transaction'
        
        )
        
 END IF)
 

END //

DELIMITER ;

 CALL failed_transaction;

INSERT INTO transactions (
    account_id,
    transaction_type,
    transaction_amount,
    transaction_date,
    transaction_status
)

VALUES (
    2,
    'RTGS',
    300000,
    NOW(),
    'Success'
);