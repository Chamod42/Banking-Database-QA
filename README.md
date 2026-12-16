# 🏦 Banking Database QA

![MySQL](https://img.shields.io/badge/MySQL-8.0-blue)
![SQL](https://img.shields.io/badge/SQL-Database%20Testing-orange)
![QA](https://img.shields.io/badge/QA-Database%20Quality%20Assurance-green)

## 📌 Project Overview

A database quality assurance project designed to validate the functionality, data integrity, and transaction reliability of a simulated banking system using MySQL.

This project demonstrates practical SQL testing, stored procedure validation, negative testing, transaction rollback, and automated database verification.

## 🛠️ Tools & Technologies

- MySQL 8.0
- MySQL Workbench
- SQL
- Visual Studio Code
- GitHub

## 🗄️ Database Architecture

The database consists of four relational tables:

- Customers
- Accounts
- Transactions
- Audit Logs

![Database EER Diagram](Database-Diagram/banking_database_eer.png)

## 🧪 Testing Coverage

- Database functional testing
- Data integrity validation
- Positive and negative testing
- Boundary value testing
- Primary and foreign key validation
- Duplicate transaction prevention
- Insufficient balance validation
- Blocked account validation
- Transaction atomicity and rollback
- Audit log verification
- Automated SQL verification

## ⚙️ Stored Procedure

The `TransferFunds` stored procedure implements:

- Account validation
- Balance validation
- Account status validation
- Automatic debit and credit operations
- Transaction recording
- Audit logging
- Automatic rollback on SQL exceptions

## 📊 Test Summary

| Metric | Result |
|---|---:|
| Database Tables | 4 |
| Documented Manual Test Cases | 14 |
| Automated SQL Checks | 8 |
| Verified Automated Passes | 8 |
| Pending Result Confirmation | 0 |
| Data Integrity Checks Passed | 5 |

## 📸 Test Evidence

### Automated SQL Verification

![Automated Results](Screenshots/01_Automated_Test_Results.png)

### Successful Fund Transfer

![Fund Transfer](Screenshots/02_Successful_Fund_Transfer.png)

### Audit Log Verification

![Audit Logs](Screenshots/03_Audit_Log_Verification.png)

### Insufficient Balance Testing

![Insufficient Balance](Screenshots/04_Insufficient_Balance_Error.png)

### Automatic Rollback Verification

![Rollback](Screenshots/05_Automatic_Rollback_Verification.png)

### Database Integrity Testing

![Integrity Results](Screenshots/06_Database_Integrity_Results.png)

## 📁 Project Structure

- `database_schema.sql` — Database tables and constraints
- `sample_data.sql` — Sample database snapshot
- `stored_procedures.sql` — Fund transfer procedure
- `manual_test_cases.sql` — Manual SQL test scenarios
- `automated_test_suite.sql` — Automated verification queries
- `Test-Report.md` — QA test report
- `Screenshots/` — Test execution evidence
- `Database-Diagram/` — Database architecture

## 🚀 Getting Started

1. Install MySQL Server 8.0 and MySQL Workbench.
2. Import `database_schema.sql` into a dedicated test environment.
3. Select the `banking_qa` database.
4. Import `sample_data.sql`.
5. Import `stored_procedures.sql`.
6. Execute `automated_test_suite.sql`.
7. Review the verification results.

Execute manual test cases individually and follow the rollback and cleanup instructions.

The sample data represents a post-test database snapshot. Automated checks validate the existing database state rather than independently executing every transfer scenario.

## 🎯 Skills Demonstrated

- Database Testing
- SQL Query Writing
- Test Case Design
- Data Integrity Validation
- Transaction Testing
- ACID Atomicity Testing
- Stored Procedure Testing
- Automated SQL Verification
- QA Documentation

## ⚠️ Disclaimer

This project is developed for educational and QA portfolio purposes using simulated banking data. It is not intended for production banking operations.

## 👨‍💻 Author

**Chamod Bandara**

Aspiring QA Engineer

- [LinkedIn](https://www.linkedin.com/in/chamod-bandara-94163b3a2/)
- [GitHub](https://github.com/Chamod42)s