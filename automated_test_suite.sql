USE banking_qa;

SELECT
    'TC_001 - Negative Balance' AS test_case,
    IF(COUNT(*) = 0, 'PASS', 'FAIL') AS result
FROM accounts
WHERE balance < 0

UNION ALL

SELECT
    'TC_002 - Invalid Amount',
    IF(COUNT(*) = 0, 'PASS', 'FAIL')
FROM transactions
WHERE amount <= 0

UNION ALL

SELECT
    'TC_003 - Same Account Transfer',
    IF(COUNT(*) = 0, 'PASS', 'FAIL')
FROM transactions
WHERE from_account_id = to_account_id

UNION ALL

SELECT
    'TC_004 - Total Balance',
    IF(SUM(balance) = 155000.00, 'PASS', 'FAIL')
FROM accounts

UNION ALL

SELECT
    'TC_005 - Successful Transaction',
    IF(COUNT(*) = 1, 'PASS', 'FAIL')
FROM transactions
WHERE reference_number = 'TRX-001'
AND status = 'SUCCESS'
AND amount = 5000.00
AND from_account_id = 1
AND to_account_id = 2

UNION ALL

SELECT
    'TC_006 - Audit Logs',
    IF(COUNT(*) = 2, 'PASS', 'FAIL')
FROM audit_logs
WHERE description = 'TRX-001'

UNION ALL

SELECT
    'TC_007 - Insufficient Balance',
    IF(COUNT(*) = 0, 'PASS', 'FAIL')
FROM transactions
WHERE reference_number = 'TRX-002'

UNION ALL

SELECT
    'TC_008 - Blocked Account Transfer',
    IF(COUNT(*) = 0, 'PASS', 'FAIL')
FROM transactions
WHERE reference_number = 'TRX-003';