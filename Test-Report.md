# Banking Database QA – Test Report

## 1. Project Overview

This project focuses on database quality assurance for a simulated banking system using MySQL.

**QA Engineer:** Chamod Bandara  
**Database:** MySQL 8.0  
**Tools:** MySQL Workbench, SQL, Visual Studio Code  
**Environment:** Local Test Environment

## 2. Testing Scope

- Database functional testing
- Data integrity testing
- Positive and negative testing
- Boundary value testing
- Foreign key validation
- Stored procedure testing
- Transaction atomicity and rollback testing
- Audit log verification
- Automated SQL verification

## 3. Manual Test Cases

| Test ID | Test Scenario |
|---|---|
| TC_001 | Database Table Verification |
| TC_002 | Customer Account Relationship |
| TC_003 | Negative Balance Validation |
| TC_004 | Negative Transaction Amount |
| TC_005 | Zero Amount Validation |
| TC_006 | Same Account Transfer |
| TC_007 | Foreign Key Validation |
| TC_008 | Insufficient Balance |
| TC_009 | Duplicate Reference and Rollback |
| TC_010 | Blocked Account Transfer |
| TC_011 | Successful Transaction Verification |
| TC_012 | Audit Log Verification |
| TC_013 | Total Balance Verification |
| TC_014 | Final Account Verification |

## 4. Test Summary

| Metric | Result |
|---|---|
| Documented Manual Test Cases | 14 |
| Automated SQL Checks | 8 |
| Verified Automated Passes | 8 |
| Remaining Automated Result | None |
| Data Integrity Checks Passed | 5 |
| Database Tables | 4 |

## 5. Test Evidence

- Automated SQL Test Results
- Successful Fund Transfer
- Audit Log Verification
- Insufficient Balance Error
- Automatic Rollback Verification
- Database Integrity Results

Test evidence is maintained in the Screenshots directory.

## 6. Key Findings

- Database constraints reject invalid financial data.
- Successful fund transfers preserve the total account balance.
- Transaction and audit records support traceability.
- Rollback mechanisms are implemented to prevent partial transactions.

## 7. Conclusion

The verified test results demonstrate database integrity and successful fund transfer functionality within the local test environment.

This project demonstrates practical database QA, SQL validation, transaction testing, and automated database verification skills.

## 8. Limitations

This is an educational banking simulation using sample data. It is not intended for production banking operations. Full concurrency, performance, and security testing are outside the current scope.