# 🏥 MediCare Plus — Hospital Performance BI System

![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?style=flat&logo=microsoft-sql-server&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=flat&logo=power-bi&logoColor=black)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat&logo=github&logoColor=white)

> A complete hospital database system with star schema data warehouse,
> advanced SQL analytics, role-based security and a 5-page interactive
> Power BI dashboard that is built for MediCare Plus Hospital.

🔗 **Repository:** https://github.com/Oluwaseyi0707/MediCarePlus_Hospital_BI

---

## 📋 Table of Contents

1. [Project Overview](#1-project-overview)
2. [Tech Stack](#2-tech-stack)
3. [Repository Structure](#3-repository-structure)
4. [Database Schema](#4-database-schema)
5. [Star Schema and Data Warehouse](#5-star-schema-and-data-warehouse)
6. [Advanced SQL Queries](#6-advanced-sql-queries)
7. [Data Validation](#7-data-validation)
8. [Security](#8-security)
9. [Power BI Dashboard](#9-power-bi-dashboard)
10. [Key Findings](#10-key-findings)
11. [Author](#11-author)

---

## 1. Project Overview

MediCare Plus is a full-stack hospital business intelligence system
covering the complete data lifecycle — from relational database design
through ETL, data warehousing, advanced analytics and interactive
dashboards. Built as part of an Advanced Analytics and BI assessment.

**What this project covers:**
- Normalized OLTP database (7 tables)
- Star schema data warehouse (4 Dim + 4 Fact tables)
- ETL enriched views for reporting
- Stored procedures, functions and audit triggers
- 23 advanced SQL queries (window functions, CTEs, LAG, LEAD)
- Data quality validation (0 violations found)
- Role-based security with RLS and dynamic data masking
- Performance optimization with covering and filtered indexes
- 5-page interactive Power BI dashboard
- AI-assisted sample data generation via Excel

---

## 2. Tech Stack

| Tool | Purpose |
|---|---|
| SQL Server 2022 | Database and data warehouse |
| SSMS | Database development and query execution |
| Power BI Desktop | Interactive dashboard |
| Excel | Sample data generation |
| GitHub | Version control |

---

## 3. Repository Structure

# MediCarePlus_Hospital_BI/

│
├── 00_Create Database/ — Database creation  
├── 01_Create Tables/ — 7 CREATE TABLE scripts  
├── 02_Insert Data/ — INSERT scripts (SSMS generated)  
├── 03_views/ — 4 ETL enriched views  
├── 04_Stored Procedures/ — Stored procedures  
├── 05_Functions/ — User-defined functions  
├── 06_Triggers/ — Audit triggers  
├── 07_Advance Queries/ — 23 analytical SQL queries  
├── 08_Advance Indexes/ — Performance indexes  
├── 09_Star schema/ — Star schema scripts  
├── 10_Data Warehouse/ — DW implementation and ETL load  
├── 11_DataValidation/ — Data quality checks  
├── 12_Security and Roles/ — RBAC, RLS, masking, audit logs  
├── Medcare erd diagram.png — ERD diagram  
├── MediCarePlus.pdf — Power BI dashboard export  
└── README.md — Project documentation



**Run order to recreate the database:**
`00` → `01` → `02` → `03` → `04` → `05` → `06` → `09` → `10` → `12`

---

## 4. Database Schema

7 normalized tables in `MediCarePlus` (OLTP):

| Table | Purpose | Key Columns |
|---|---|---|
| Departments | Hospital departments | department_id, department_name, location |
| Doctors | Doctor profiles | doctor_id, specialization, department_id |
| Patients | Patient demographics | patient_id, date_of_birth, national_id |
| Appointments | Visit records | appointment_id, patient_id, doctor_id, status |
| MedicalRecords | Diagnoses and notes | record_id, diagnosis_code, follow_up_required |
| Prescriptions | Medication orders | prescription_id, medication_name, duration_days |
| Billing | Financial transactions | billing_id, total_amount, payment_status |

**Data volume:** 5,000 patients · 8,000 appointments · 10,000 billing records · 7,000 medical records · 8,397 prescriptions

---

## 5. Star Schema and Data Warehouse

Physical star schema implemented in a separate `MediCarePlus_DW` database:
# Dimension tables vs Fact tables 
DimDate (1,826 rows) → FactAppointments (8,000)  
DimPatients (5,000) → FactBilling (10,000)  
DimDoctors (180) → FactMedicalRecords (7,000)  
DimDepartments (12) → FactPrescriptions (8,397)  


Key differences from OLTP: surrogate keys, denormalized department_name
on DimDoctors, computed outstanding_balance on FactBilling,
pre-calculated age on DimPatients, and status flag columns on FactAppointments.

---

## 6. Advanced SQL Queries

23 queries across 4 levels:

| Level | Queries | Techniques |
|---|---|---|
| Basic Analysis | 1–11 | GROUP BY, JOIN, TOP N, ORDER BY |
| Window Functions | 12–14 | RANK(), NTILE(), SUM() OVER(), PARTITION BY |
| CTEs and Subqueries | 15–18 | LAG(), LEAD(), WITH clause, correlated subqueries |
| Advanced Aggregations | 19–23 | ROW_NUMBER(), CASE WHEN, aging analysis, cost breakdown |

Highlights: MoM revenue with LAG, YoY comparison, patient retention
with LEAD, top diagnosis per department with ROW_NUMBER(),
doctor quartile ranking with NTILE().

---

## 7. Data Validation

| Check | Result |
|---|---|
| Null values in critical columns | ✅ 0 found |
| Duplicate records | ✅ 0 found |
| Referential integrity violations | ✅ 0 found |
| Business rule violations | ✅ 0 found |

All 10,000+ records passed every validation check.

---

## 8. Security

**7 database roles:**
IT_Administrator · Hospital_Administrator · DataAnalyst · Doctor · BillingOfficer · Nurse · Receptionist

**Additional features:**
- Row Level Security — doctors see only their own records
- Dynamic Data Masking — phone, email, national ID masked for lower-privilege users
- Audit triggers — all Billing and MedicalRecord updates logged with timestamp and username

---

## 9. Power BI Dashboard

5-page interactive dashboard connected to MediCarePlus SQL Server.
All 20+ DAX measures centralized in a `_Measures` table.

| Page | Audience | KPIs |
|---|---|---|
| Home | All | Navigation + 4 headline stats + last refresh |
| Executive Overview | Management | Revenue $314.89M · Appointments 8K · Collection Rate 77.34% · Avg Revenue/Appt $39.36K |
| Clinical Insights | Medical Director | Medical Records 8K · Prescriptions 9K · Follow-Up Rate 39.85% · Avg Rx/Record 1.20 |
| Operational & Financial | Finance/Ops | Collected $243.53M · Outstanding $71.36M · Avg Appts/Doctor 44.44 · Avg Bill $31.49K |
| Billing Detail | Finance | Full scrollable transaction table with conditional formatting |

**Notable DAX:**
```dax
Revenue MoM % =
VAR PM = CALCULATE([Total Revenue], PREVIOUSMONTH('Date Table'[Date]))
VAR MoM = DIVIDE([Total Revenue], PM) - 1
RETURN IF(ISBLANK(PM), "No prior month",
       IF(MoM > 0, "▲ ", "▼ ") & FORMAT(MoM, "0.0%"))

Revenue by Department =
CALCULATE(
    SUM(FactBilling[total_amount]),
    USERELATIONSHIP(FactBilling[appointment_id], FactAppointments[appointment_id])
)
```

---

## 10. Key Findings

| Metric | Value |
|---|---|
| Total Revenue | $314.89M |
| Collection Rate | 77.34% — $71.36M outstanding |
| Top Department | Orthopedics — 734 appointments · $27.70M revenue |
| Top Diagnosis | Migraine — 814 cases |
| Most Prescribed | Omeprazole — 788 prescriptions |
| Follow-Up Rate | 39.85% — 4 in 10 records need follow-up |
| Top Doctor | Kehinde — 799 appointments |
| Avg Bill Amount | $31.49K per billing record |

**Key recommendations:**
1. Automate billing reminders for the $71.36M outstanding balance
2. Expand insurance partnerships — currently only ~10% of revenue
3. Investigate H2 revenue decline (Mar $31.15M → Dec $21.76M)
4. Review follow-up clinic capacity — 39.85% rate is significant

---

## 11. Author

Akitoye MIchael Oluwaseyi
Statistics Graduate · Lagos State, Nigeria

*Advanced Analytics and Business Intelligence Assessment*

---

*MediCare Plus Hospital Performance BI System*
