-- Banking Database QA Project
-- Manual SQL Test Cases
-- Author: Chamod Bandara
-- Database: MySQL 8.0

USE banking_qa;

-- TC_001: Verify Database Tables
-- Expected: Four tables
SHOW TABLES;


-- TC_002: Verify Customer Account Relationship
-- Expected: Valid customer-account relationships
SELECT c.full_name, a.account_number, a.balance
FROM customers c
INNER JOIN accounts a
ON c.customer_id = a.customer_id;


-- TC_003: Negative Balance Testing
-- Expected: Error 3819
START TRANSACTION;

UPDATE accounts
SET balance = -1000
WHERE account_id = 1;

ROLLBACK;


-- TC_004: Negative Transaction Amount
-- Expected: Error 3819
START TRANSACTION;

INSERT INTO transactions
(reference_number, from_account_id,
 to_account_id, amount, status)
VALUES ('TEST-NEG-001', 1, 2, -5000, 'PENDING');

ROLLBACK;


-- TC_005: Zero Amount Testing
-- Expected: Error 3819
START TRANSACTION;

INSERT INTO transactions
(reference_number, from_account_id,
 to_account_id, amount, status)
VALUES ('TEST-ZERO-001', 1, 2, 0, 'PENDING');

ROLLBACK;


-- TC_006: Same Account Transfer
-- Expected: Error 3819
START TRANSACTION;

INSERT INTO transactions
(reference_number, from_account_id,
 to_account_id, amount, status)
VALUES ('TEST-SAME-001', 1, 1, 5000, 'PENDING');

ROLLBACK;


-- TC_007: Foreign Key Validation
-- Expected: Error 1452
START TRANSACTION;

INSERT INTO transactions
(reference_number, from_account_id,
 to_account_id, amount, status)
VALUES ('TEST-FK-001', 1, 999, 5000, 'PENDING');

ROLLBACK;


-- TC_008: Insufficient Balance
-- Expected: Error 1644
CALL TransferFunds('TRX-002', 1, 2, 60000);


-- TC_009: Duplicate Reference and Rollback
-- Expected: Error 1062
CALL TransferFunds('TRX-001', 1, 2, 1000);


-- TC_010: Blocked Account Testing
-- Expected: Error 1644
UPDATE accounts
SET status = 'BLOCKED'
WHERE account_id = 1;

CALL TransferFunds('TRX-003', 1, 2, 1000);

-- Restore account status
UPDATE accounts
SET status = 'ACTIVE'
WHERE account_id = 1;


-- TC_011: Successful Transaction Verification
-- Expected: One successful transaction
SELECT *
FROM transactions
WHERE reference_number = 'TRX-001';


-- TC_012: Audit Log Verification
-- Expected: Two audit records
SELECT *
FROM audit_logs
WHERE description = 'TRX-001';


-- TC_013: Total Balance Verification
-- Expected: 155000.00
SELECT SUM(balance) AS total_balance
FROM accounts;


-- TC_014: Final Account Verification
-- Expected balances: 45000, 35000, 75000
SELECT account_id, account_number, balance, status
FROM accounts;