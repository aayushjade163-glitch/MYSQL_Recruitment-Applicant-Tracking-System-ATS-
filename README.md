
# Recruitment & Applicant Tracking System (ATS)

A MySQL-based database project designed to manage recruitment operations and analyse hiring activities through relational database design and SQL business insights.

## Project Overview

The Recruitment & Applicant Tracking System (ATS) is designed to organize and analyse recruitment data involving companies, candidates, job postings, applications, interviews, and job offers.

The project uses MySQL to build a relational database with interconnected tables, enforce data integrity through constraints, and perform business analysis using 24 SQL queries.

The analysis focuses on recruitment trends, candidate distribution, application performance, interview outcomes, offer acceptance rates, salary analysis, and hiring efficiency.

## Project Objectives

- Design and implement a relational database using MySQL.
- Establish relationships between recruitment entities using Primary Keys and Foreign Keys.
- Maintain data integrity using database constraints.
- Analyse recruitment data using SQL queries.
- Identify hiring trends and recruitment performance.
- Generate meaningful business insights to support data-driven recruitment decisions.

## Dataset Overview

The project uses seven CSV datasets containing synthetic recruitment records.

| Dataset | Records | Description |
|---|---:|---|
| Companies | 30 | Company details, industries, company size, and headquarters |
| Candidates | 500 | Candidate profiles, education, experience, city, and skills |
| Jobs | 120 | Job postings, departments, employment types, and salary ranges |
| Applications | 800 | Candidate applications, recruitment sources, stages, and scores |
| Interviews | 1,200 | Interview rounds, modes, results, and interviewer roles |
| Offers | 120 | Offered salaries, offer statuses, and acceptance dates |
| Application Stage History | 2,400 | Historical records of application-stage changes |

**Total Records: 5,170**

## Database Schema

The project consists of six interconnected MySQL tables:

| Table | Primary Key | Description |
|---|---|---|
| companies | company_id | Stores company information |
| candidates | candidate_id | Stores candidate information |
| jobs | job_id | Stores job postings linked to companies |
| applications | application_id | Stores candidate applications linked to jobs |
| interviews | interview_id | Stores interview details linked to applications |
| offers | offer_id | Stores offer details linked to applications |

### Database Relationships

- One company can post multiple jobs.
- One candidate can apply for multiple jobs.
- One job can receive multiple applications.
- One application can have multiple interview records.
- One application can have at most one offer.

The database uses Primary Keys, Foreign Keys, UNIQUE constraints, NOT NULL constraints, CHECK constraints, and DEFAULT values to maintain data consistency.

## Business Insights – 24 SQL Queries

The project includes 24 SQL queries divided into six analytical sections.

### 1. Company and Job Analysis

1. How many companies are registered in the ATS system, and how are they distributed across different industries?
2. Which companies have posted the highest number of jobs?
3. How many jobs are currently Open, Closed, Filled, and Paused?
4. Which departments have the highest number of job postings?
5. What is the average salary range across different job roles and employment types?
6. How many jobs were posted each month during 2025?

### 2. Candidate Analysis

7. How are candidates distributed across different educational qualifications and skill areas?
8. Which cities have the highest number of registered candidates?
9. How are candidates distributed across different experience levels?

### 3. Application Analysis

10. How many applications were received each month during 2025?
11. Which recruitment sources generated the highest number of candidate applications?
12. What is the current distribution of applications across different recruitment stages?
13. Which job positions received the highest number of applications?
14. Which candidates have applied for multiple job positions?
15. Which recruitment sources generated the highest number of successful hires?
16. What is the average application score across different recruitment stages?

### 4. Interview Analysis

17. How many interviews were conducted in each interview round and what were their respective results?
18. What is the interview pass percentage for each interview round?
19. Which interview mode was used most frequently?

**Q18 Calculation:** The pass percentage is calculated using only interviews with final decisions (Pass and Fail). Pending and On Hold interviews are excluded from the denominator.

### 5. Offer and Hiring Analysis

20. How many offers were Accepted, Declined, and Pending?
21. What is the overall offer acceptance rate?
22. What is the average salary offered across different job roles?
23. What is the average time taken to hire a candidate, from initial application to successful offer acceptance?

**Q21 Calculation:** Offer acceptance rate is calculated among decided offers (Accepted and Declined). Pending offers are excluded from the denominator.

**Q22 Calculation:** Average offered salary is grouped by job title, combining different job postings with the same title.

**Q23 Calculation:** Average hiring duration is calculated using the difference between application date and acceptance date for accepted offers.

### 6. Additional Business Analysis

24. Which job positions received more applications than the average number of applications per job?

## SQL Concepts and Functions Used

The project demonstrates practical implementation of the following MySQL concepts:

- Database and Table Creation
- Primary Keys and Foreign Keys
- UNIQUE, NOT NULL, CHECK, and DEFAULT Constraints
- INNER JOIN
- Aggregate Functions: COUNT(), SUM(), AVG(), MIN(), MAX()
- GROUP BY and ORDER BY
- HAVING Clause
- CASE WHEN Statements
- Subqueries
- DISTINCT
- Date Functions: MONTH(), YEAR(), DATEDIFF()
- ROUND() and Percentage Calculations
- LIMIT
- NULLIF() for division-by-zero protection

## Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| MySQL | Relational database management |
| MySQL Workbench | Database creation, SQL execution, and data import |
| SQL | Data retrieval, manipulation, and business analysis |
| CSV | Dataset storage and import |

## Project Structure

```text
Recruitment-and-Applicant-Tracking-System/
│
├── README.md
│
├── Recruitment & Applicant Tracking System.sql
│
└── Dataset/
    ├── companies.csv
    ├── candidates.csv
    ├── jobs.csv
    ├── applications.csv
    ├── interviews.csv
    ├── offers.csv
    └── application_stage_history.csv
```

## How to Run the Project

### Prerequisites

- MySQL Server 8.0 or later
- MySQL Workbench
- CSV dataset files

### Step 1: Clone the Repository

```bash
git clone https://github.com/aayushjade163-glitch/MYSQL_Recruitment-Applicant-Tracking-System-ATS-.git
```

### Step 2: Open the SQL File

Open the Recruitment & Applicant Tracking System.sql file in MySQL Workbench.

### Step 3: Create the Database

Execute the database creation and table creation statements.

The database will be created as:

```sql
CREATE DATABASE ATS_Recruitment;
USE ATS_Recruitment;
```

### Step 4: Import the CSV Datasets

Import the CSV files into their respective tables using the MySQL Workbench Table Data Import Wizard.

Recommended import order:

1. companies.csv
2. candidates.csv
3. jobs.csv
4. applications.csv
5. interviews.csv
6. offers.csv

Ensure that date columns are imported using the correct DATE format, especially offer_date and acceptance_date in offers.csv.

Note: application_stage_history.csv is provided as supplemental data. The current SQL schema and 24 queries use the six core tables and do not create or import this additional table.

### Step 5: Execute SQL Queries

After importing the datasets successfully, execute the 24 business insight queries to analyse recruitment operations and generate meaningful results.

## Key Learning Outcomes

- Understanding relational database design and normalization.
- Implementing database relationships using Primary and Foreign Keys.
- Working with real-world-style structured recruitment datasets.
- Writing SQL queries for business analysis.
- Applying joins, subqueries, aggregate functions, and conditional statements.
- Analysing recruitment performance and hiring trends.
- Translating business questions into SQL queries and meaningful insights.

## Future Enhancements

- Integrate Python with MySQL using MySQL Connector.
- Implement CRUD operations using Python.
- Develop automated recruitment analytics using Pandas and NumPy.
- Generate recruitment reports and visualizations using Matplotlib and Seaborn.
- Explore predictive analytics for recruitment and hiring trends.

## Author

**Aayush Jade**

B.Tech Computer Engineering Student

- GitHub: https://github.com/aayushjade163-glitch
- LinkedIn: https://www.linkedin.com/in/aayush-jade-0b0379370

---

**Project:** Recruitment & Applicant Tracking System (ATS)

**Database:** MySQL

**Analysis:** 24 SQL Business Insights
