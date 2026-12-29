# Hospital Management System

## Project Overview

A MySQL-based Hospital Management System for a BCA practical project. It
organizes information about patients, doctors, appointments, medical
records, billing, and departments.

## Database

-   Database name: `Hospital_Management`
-   DBMS: MySQL 8

## Tables

1.  `Patients` -- patient details and admission/discharge dates.
2.  `Doctors` -- doctor details, specialization, consultation fee, and
    experience.
3.  `Appointments` -- appointments linked to patients and doctors.
4.  `Medical_Records` -- diagnosis, prescription, and treatment date.
5.  `Billing` -- invoices, amounts, payment status, and payment dates.
6.  `Departments` -- department details.
7.  `Doctor_Department` -- links doctors with departments.

## SQL Concepts Demonstrated

-   Database and table creation
-   INSERT, UPDATE, DELETE, and SELECT
-   WHERE, ORDER BY, GROUP BY, HAVING, and LIMIT
-   AND, OR, and NOT operators
-   Aggregate functions: COUNT, SUM, AVG, MAX, MIN
-   Primary keys and foreign keys
-   INNER JOIN, LEFT JOIN, RIGHT JOIN, and FULL OUTER JOIN using `UNION`
-   Subqueries
-   Date and time functions
-   String functions
-   Window functions: RANK and SUM OVER
-   CASE expressions

## How to Run

1.  Open MySQL Workbench.
2.  Open the project's SQL script.
3.  Execute the script using MySQL 8.
4.  Run `SHOW TABLES;` to verify table creation.
5.  Run the included SELECT queries to view sample records and results.

## Notes

-   The script starts with `DROP DATABASE IF EXISTS`. This deletes an
    existing database with the same name. Back up important data before
    running it.
-   The script inserts sample records for practice.
-   Some queries may return empty results with a small sample dataset
    (for example, a query searching for doctors with more than 50
    appointments).
-   The SQL script is intended for MySQL 8.
