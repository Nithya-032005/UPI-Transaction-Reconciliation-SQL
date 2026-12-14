# Payment Tracker & UPI Reconciliation (MySQL)

An end-to-end SQL-based data analytics project focused on analyzing UPI payment performance, transaction failures, payment recovery, bank and UPI application reliability, and refund reconciliation.
The project uses MySQL to identify payment trends, evaluate transaction success rates, analyze failed and pending payments, and uncover business insights from e-commerce payment data.

## 1. Project Objectives
- Analyze UPI transaction performance across different payment statuses.
- Identify failed and pending transactions and evaluate payment recovery.
- Measure bank-wise and UPI app-wise transaction success rates.
- Analyze repeated payment attempts and recovered revenue.
- Investigate refund requests and refund status distribution.
- Perform customer-wise and region-wise refund analysis.
- Identify payment inconsistencies through cross-table reconciliation.

## 2. Database Schema & Tables
The project consists of the following seven relational tables:

| Table Name         | Description |
| `banks`            | Bank information |
| `customers`        | Customer details |
| `merchants`        | Merchant information |
| `orders`           | Order details |
| `upi_transactions` | UPI payment transaction records |
| `payment_failures` | Failed payment details and reasons |
| `returns_refunds`  | Return and refund records |

## 3. Project Structure
```text
Payment Tracker & UPI Reconciliation/
│
├── Raw DataSet/
│   └── Original CSV datasets
│
├── Cleaned Dataset/
│   └── Cleaned and standardized CSV datasets
│
├── SQL_Queries/
│   ├── 01_Database_Setup.sql
│   ├── 02_Table_Creation.sql
│   ├── 03_Data_Quality.sql
│   ├── 04_Data_Cleaning.sql
│   ├── 05_Exploratory_Analysis.sql
│   ├── 06_Business_Analysis.sql
│   └── 07_Business_Analysis.sql
│
├── SQL_Output/
│   └── Exported SQL query result CSV files
│
└── README.md
```

## 4. Key Analytical Areas

### 4.1 Transaction Performance
- Transaction status distribution (Success, Failed, Pending).
- Successful payment analysis.
- Recovered revenue from orders with previous failed attempts.
- Unrecovered payment analysis.

### 4.2 Bank & UPI App Performance
- Bank-wise transaction volume and success rates.
- UPI application-wise transaction performance.
- Ranking banks and UPI applications using window functions.
- Failed transaction and payment recovery patterns.

### 4.3 Refund Reconciliation
- Refund status distribution.
- Customer-wise refund analysis.
- Region-wise refund analysis.
- Payment mode-wise refund analysis.
- Refund rate and refund performance rankings.

### 4.4 Failure & Reconciliation Diagnostics
- Payment failure analysis and failure reasons.
- Repeated failed payment attempts.
- Transaction and order-level reconciliation.
- Cross-table payment and refund consistency checks.

## 5. Tools & Technologies
- **Database:** MySQL Server
- **IDE:** MySQL Workbench 8.0
- **Query Language:** SQL
- **Data Sources:** CSV datasets
**SQL Concepts Used:**
- Joins
- Common Table Expressions (CTEs)
- Subqueries
- Aggregate Functions
- CASE Statements
- Window Functions
- ROW_NUMBER(), RANK(), DENSE_RANK()
- Conditional Aggregation
- Data Cleaning and Validation

## 6. Key Business Insights
The project focuses on identifying actionable insights from payment transaction data, including:
- Overall payment success, failure, and pending transaction patterns.
- Revenue recovered through successful payment retries.
- Banks with higher and lower transaction success rates.
- UPI applications with different transaction reliability levels.
- Customer and regional refund trends.
- Payment failures and potential reconciliation inconsistencies.
*Actual findings and numerical results will be documented based on the final SQL query outputs.*

## 7. How to Run the Project
1. Install MySQL Server and MySQL Workbench.
2. Download or clone this repository.
3. Open MySQL Workbench and connect to your MySQL Server.
4. Execute the SQL scripts in the appropriate sequential order.
5. Import the required CSV datasets into the database.
6. Run the business analysis queries.
7. Export relevant query results as CSV files into the `SQL_Output/` folder.

## 8. Project Outcome
This project demonstrates practical SQL skills in relational database management, data quality checks,data cleaning,business analysis,transaction performance evaluation,and payment reconciliation.
It showcases how SQL can be used to transform raw transactional data into meaningful business insights that support data-driven decision-making.

##Feedback & Acknowledgments
Your feedback and suggestions on my project are sincerely appreciated. Thank you for taking the time to review my work.

---
