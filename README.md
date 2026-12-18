# Healthcare Management Database System

## Project Overview

This project is a Healthcare Management Database System developed using MySQL. The database is designed to manage basic clinic operations, including patient information, doctor details, appointments, medical records, prescriptions, medications, and payments.

The project demonstrates relational database concepts such as primary keys, foreign keys, constraints, CRUD operations, JOIN queries, aggregate functions, and normalization.

## Database Name

healthcare_management_db

## Features

- Patient Management
- Doctor Management
- Appointment Management
- Medical Records Management
- Prescription Management
- Medication Management
- Payment Management
- CRUD Operations (Create, Read, Update, Delete)
- Data Retrieval using SQL Queries
- JOIN Operations
- Aggregate Functions (COUNT, SUM)
- Data Integrity using Primary Keys and Foreign Keys
- Database Normalization

## Database Tables

### 1. Patients
Stores patient personal and contact information.

| Column | Description |
|---|---|
| patient_id | Unique patient ID |
| first_name | Patient first name |
| last_name | Patient last name |
| date_of_birth | Patient date of birth |
| gender | Patient gender |
| email | Patient email |
| phone | Patient phone number |
| address | Patient address |

### 2. Doctors
Stores doctor information and specializations.

| Column | Description |
|---|---|
| doctor_id | Unique doctor ID |
| first_name | Doctor first name |
| last_name | Doctor last name |
| specialization | Medical specialization |
| department | Doctor department |
| email | Doctor email |
| phone | Doctor phone number |

### 3. Medications
Stores medication details.

| Column | Description |
|---|---|
| medication_id | Unique medication ID |
| medication_name | Name of medication |
| strength | Medication strength |
| form | Medication form |

### 4. Appointments
Stores patient appointment details and links patients with doctors.

| Column | Description |
|---|---|
| appointment_id | Unique appointment ID |
| patient_id | Reference to patient |
| doctor_id | Reference to doctor |
| appointment_start | Appointment start date and time |
| appointment_end | Appointment end date and time |
| status | Appointment status |
| reason | Reason for appointment |

### 5. Medical Records
Stores diagnosis and treatment information associated with appointments.

| Column | Description |
|---|---|
| record_id | Unique medical record ID |
| appointment_id | Reference to appointment |
| diagnosis | Patient diagnosis |
| treatment | Treatment details |
| notes | Additional notes |
| created_at | Record creation date and time |

### 6. Prescriptions
Stores prescription details and links medical records with medications.

| Column | Description |
|---|---|
| prescription_id | Unique prescription ID |
| record_id | Reference to medical record |
| medication_id | Reference to medication |
| prescription_date | Date of prescription |
| dosage | Medication dosage |
| frequency | Medication frequency |
| duration_days | Duration in days |
| quantity | Prescribed quantity |
| instructions | Additional instructions |

### 7. Payments
Stores payment information related to appointments.

| Column | Description |
|---|---|
| payment_id | Unique payment ID |
| appointment_id | Reference to appointment |
| amount | Payment amount |
| payment_date | Date of payment |
| payment_method | Payment method |
| payment_status | Payment status |

## Entity Relationship Diagram

The ER diagram illustrates the relationships between the seven database tables, including their primary keys and foreign keys.

![Healthcare Management ER Diagram](ER-DIAGRAM-FILENAME.png)

## SQL Operations Implemented

### CREATE
Creates the database and its tables.

### INSERT
Inserts sample data into all seven tables.

### SELECT
Retrieves patient, doctor, appointment, and other database information.

### UPDATE
Updates existing records, such as appointment status.

### DELETE
Deletes selected records from the database.

## JOIN Queries

- INNER JOIN – Retrieves matching records from related tables.
- LEFT JOIN – Retrieves all records from the left table and matching records from the right table.
- Multiple-table JOIN – Combines patient, doctor, appointment, and medical record information.

## Aggregate Functions

- COUNT() – Counts records.
- SUM() – Calculates the total payment amount.
- GROUP BY – Groups records for summary results.

## Database Normalization

The database structure follows normalization principles to reduce data redundancy and maintain data consistency.

- First Normal Form (1NF): Stores atomic values in columns.
- Second Normal Form (2NF): Uses primary keys and avoids partial dependencies.
- Third Normal Form (3NF): Separates related information into different tables to reduce unnecessary dependencies.

## Sample Data

The database contains seven tables, with five sample records in each table, making a total of 35 records.

## Tools Used

- MySQL
- MySQL Workbench
- GitHub

## Project Files

- Healthcare_Management_Database.sql – SQL database script
- ER-DIAGRAM-FILENAME.png – Entity Relationship Diagram
- README.md – Project documentation

## Author

Name: Nandini Chennam

University: GISMA University of Applied Sciences

Module: B103E – Databases and Big Data
