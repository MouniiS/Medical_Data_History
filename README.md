# Medical_Data_History
# Medical Data History SQL Project

## Project Overview

This project focuses on querying and analyzing a healthcare database using SQL. The objective is to extract meaningful insights from patient, admission, doctor, and province data by solving a series of SQL problems involving filtering, aggregation, joins, grouping, and string functions.

The project contains 34 SQL queries covering basic, intermediate, and advanced SQL concepts.

---

## Database Information

Database Name: `project_medical_data_history`

Tables Used:

1. patients
2. admissions
3. doctors
4. province_names

---

## Database Schema

### Patients Table

- patient_id
- first_name
- last_name
- gender
- birth_date
- city
- allergies
- height
- weight
- province_id

### Admissions Table

- patient_id
- admission_date
- discharge_date
- diagnosis
- attending_doctor_id

### Doctors Table

- doctor_id
- first_name
- last_name
- specialty

### Province Names Table

- province_id
- province_name

---

## Relationships

- patients.patient_id = admissions.patient_id
- admissions.attending_doctor_id = doctors.doctor_id
- patients.province_id = province_names.province_id

---

## SQL Concepts Covered

### Basic SQL

- SELECT
- WHERE
- ORDER BY
- DISTINCT
- IN
- BETWEEN
- LIKE

### Aggregate Functions

- COUNT()
- SUM()
- MAX()
- MIN()
- AVG()

### String Functions

- CONCAT()
- UPPER()
- LOWER()
- CHAR_LENGTH()

### Date Functions

- YEAR()
- DAY()

### Conditional Functions

- CASE
- COALESCE

### Advanced SQL

- JOINs
- Subqueries
- GROUP BY
- HAVING
- UNION ALL

---

## Problem Statements Solved

### Patient Analysis

- Male patients list
- Patients without allergies
- Patients whose names start with C
- Patients within specific weight range
- Patients born in 2010
- Tallest patient
- Unique birth years
- Unique patient names
- Patients born during the 1970s
- Obesity classification

### Admission Analysis

- Total admissions
- Same-day admission and discharge
- Admissions for a specific patient
- Dementia diagnosis reports
- Repeated diagnoses
- Day-wise admission statistics

### Doctor Analysis

- Doctor-patient relationships
- Epilepsy patients treated by Lisa
- Specialty-based analysis

### Province & City Analysis

- Province names for patients
- Cities in Nova Scotia (NS)
- Population by city
- Province-wise height analysis

### Data Aggregation

- Allergy popularity
- Weight groups
- Gender distribution
- Height and weight statistics

---

## Files Included

### SQL_queries.sql

Contains all 34 SQL solutions implementing:

- Data retrieval queries
- Aggregate analysis
- Joins
- Subqueries
- Conditional logic

### README.md

Project documentation, schema details, objectives, and SQL concepts used.

---

## Sample Queries

### Male Patients

```sql
SELECT first_name,
       last_name,
       gender
FROM patients
WHERE gender='M';
```

### Total Admissions

```sql
SELECT COUNT(*) AS total_admissions
FROM admissi*ns;
```

### Patient Full Name

``*sql
SELECT CONCAT(first_name,' ',l*st_name) AS full_name
FROM patient*;
```

---

## Key Learning Outcom*s

After completing this project, *he following skills were strengthe*ed:

- Writing efficient SQL queri*s
- Working with relational databa*es
- Using joins across multiple t*bles
- Applying aggregate function*
- Handling missing values
- Perfo*ming healthcare data analysis
- Bu*lding complex analytical queries

*--

## Tools Used

- MySQL
- SQL W*rkbench / php*yAdmin
- DataMites*SQL Server

---

## Author*
S. Mounika

Computer Science*Student

Project: Medical Data His*ory SQL Analysis

---

## Conclusi*n

This project demonstrates pract*cal SQL knowledge through healthca*e data analysis. It covers essenti*l database operations, data aggreg*tion, filtering, joins* subqueries, and reporting techniq*es commonly used in real-world dat* analytics and database developmen* projects.
