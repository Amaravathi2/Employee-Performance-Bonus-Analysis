#  ScienceQtech — Employee Performance Mapping

A **SQL Server (T-SQL)** course-end project for the **SQL Training Certification**, focused on analysing employee performance, salary distribution, project assignments, and role compliance for a Data Science startup.

---

##  Project Overview

ScienceQtech is a startup operating in the Data Science field, working on projects such as fraud detection, market basket analysis, self-driving cars, supply chain, lung cancer detection, customer sentiment, and drug discovery.

With the annual appraisal cycle approaching, the HR department requires a Junior Database Administrator to generate reports on employee details, performance ratings, and project involvement — enabling data-driven decisions on bonuses, training, and role alignment.

---

## Repository Contents

```
├── employee_performance_mapping.sql       # Complete T-SQL script (all 17 tasks)
├── emp_record_table.csv                   # Employee records dataset
├── proj_table.csv                         # Project details dataset
├── data_science_team.csv                  # Data Science team dataset
├── problem_statement.docx                 # Original project brief
└── README.md
```

---

##  Database Schema

**Database name:** `employee`

### emp_record_table
| Column | Description |
|---|---|
| EMP_ID | Unique employee ID |
| FIRST_NAME | First name |
| LAST_NAME | Last name |
| GENDER | Gender (M/F) |
| ROLE | Job title |
| DEPT | Department |
| EXP | Years of experience |
| COUNTRY | Country of residence |
| CONTINENT | Continent |
| SALARY | Employee salary |
| EMP_RATING | Performance rating (1–5) |
| MANAGER_ID | ID of reporting manager |
| PROJ_ID | Assigned project ID |

### proj_table
| Column | Description |
|---|---|
| PROJECT_ID | Unique project ID |
| PROJ_NAME | Name of the project |
| DOMAIN | Business domain |
| START_DATE | Project start date |
| CLOSURE_DATE | Project end date |
| DEV_QTR | Development quarter |
| STATUS | Current status (DONE / WIP / YTS / DELAYED) |

### data_science_team
Subset of `emp_record_table` containing only Data Science team members (excludes salary and rating columns).

---

## 🔗 Entity Relationships

```
emp_record_table.PROJ_ID     ──→  proj_table.PROJECT_ID      (Many-to-One)
emp_record_table.MANAGER_ID  ──→  emp_record_table.EMP_ID    (Self-referencing)
data_science_team.EMP_ID     ──→  emp_record_table.EMP_ID    (One-to-One subset)
```

---

## Tasks Covered (17 Tasks)

| # | Task | Concepts Used |
|---|---|---|
| 1 | Create database, tables & insert all data | `CREATE DATABASE`, `CREATE TABLE`, `INSERT`, Foreign Keys |
| 2 | ER Diagram | Entity relationships documented |
| 3 | Fetch employee details with department | `SELECT` |
| 4 | Filter employees by EMP_RATING (<2, >4, 2–4) | `WHERE`, `BETWEEN` |
| 5 | Concatenate names of Finance employees | `CONCAT`, Column Alias |
| 6 | List managers with reporter count | Self `JOIN`, `GROUP BY`, `COUNT` |
| 7 | List Healthcare & Finance employees | `UNION` |
| 8 | Employee details with max dept rating | `MAX() OVER (PARTITION BY)` Window Function |
| 9 | Min and max salary per role | `MIN`, `MAX`, `GROUP BY` |
| 10 | Rank employees by experience | `RANK() OVER (ORDER BY)` Window Function |
| 11 | View for employees with salary > 6000 | `CREATE VIEW` |
| 12 | Employees with experience > 10 years | Nested Subquery |
| 13 | Stored procedure for experience > 3 years | `CREATE PROCEDURE`, `EXEC` |
| 14 | Stored function to validate job profiles against org standard | `CREATE FUNCTION`, `IF/ELSE IF`, `dbo.FunctionName()` |
| 15 | Index on FIRST_NAME for query optimisation | `CREATE INDEX`, `SET STATISTICS IO/TIME ON` |
| 16 | Bonus calculation (5% × salary × rating) | Arithmetic expressions |
| 17 | Average salary by continent and country | `AVG`, `GROUP BY` with multiple columns |

---

##  Job Profile Standard (Task 14)

| Experience | Expected Role |
|---|---|
| ≤ 2 years | JUNIOR DATA SCIENTIST |
| > 2 and ≤ 5 years | ASSOCIATE DATA SCIENTIST |
| > 5 and ≤ 10 years | SENIOR DATA SCIENTIST |
| > 10 and ≤ 12 years | LEAD DATA SCIENTIST |
| > 12 and ≤ 16 years | MANAGER |

---

##  How to Run

1. Open **SQL Server Management Studio (SSMS)** or **Azure Data Studio**
2. Connect to your SQL Server instance
3. Open `employee_performance_mapping.sql`
4. Run the full script — it will:
   - Create the `employee` database
   - Create all three tables
   - Insert all data from the CSV files
   - Execute all 17 task queries
5. To run individual tasks, use the task comments (e.g., `-- TASK 11`) to navigate

> **Note:** The script uses **T-SQL (SQL Server)** syntax. It is **not** compatible with MySQL or PostgreSQL without modification.

---

##  Tools & Technologies

- **SQL Server** — Database engine
- **T-SQL** — Query language
- **SSMS** — SQL Server Management Studio (recommended IDE)
- **Window Functions** — `RANK()`, `MAX() OVER PARTITION BY`
- **Stored Procedures & Functions** — `CREATE PROCEDURE`, `CREATE FUNCTION`
- **Views & Indexes** — Query optimisation and reusability

---

##  Key SQL Concepts Demonstrated

- DDL: `CREATE DATABASE`, `CREATE TABLE`, `CREATE VIEW`, `CREATE INDEX`
- DML: `INSERT`, `SELECT`
- Joins: Self-join for manager hierarchy
- Set Operations: `UNION`
- Subqueries: Nested `SELECT` inside `WHERE`
- Window Functions: `RANK()`, `MAX() OVER (PARTITION BY)`
- Stored Routines: Procedure (`EXEC`) and scalar function (`dbo.Function()`)
- Conditional Logic: `CASE`, `IF/ELSE IF` inside functions
- Aggregations: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`
- Performance: `CREATE INDEX`, `SET STATISTICS IO ON`, Execution Plan

---

## 📄 License

This project was created for educational purposes as part of an SQL Training Certification course.
