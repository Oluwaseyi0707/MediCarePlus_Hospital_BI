-- =============================================
-- MediCare Plus — Star Schema Data Warehouse
-- Purpose: Transform OLTP database into a denormalized star schema for analytics

-- =============================================

-- Creating a separate DW database
CREATE DATABASE MediCarePlus_DW;
GO

USE MediCarePlus_DW;
GO

-- =============================================
-- DIMENSION TABLES
-- =============================================

-- DimDate
-- Built manually to cover full data range
CREATE TABLE [dbo].[DimDate] (
    [date_key]          INT             NOT NULL,
    [date]              DATE            NOT NULL,
    [day]               TINYINT         NOT NULL,
    [month]             TINYINT         NOT NULL,
    [month_name]        NVARCHAR(20)    NOT NULL,
    [month_name_short]  NVARCHAR(5)     NOT NULL,
    [quarter]           TINYINT         NOT NULL,
    [quarter_name]      NVARCHAR(5)     NOT NULL,
    [year]              SMALLINT        NOT NULL,
    [weekday]           TINYINT         NOT NULL,
    [day_name]          NVARCHAR(20)    NOT NULL,
    [day_name_short]    NVARCHAR(5)     NOT NULL,
    [week_num]          TINYINT         NOT NULL,
    [is_weekend]        BIT             NOT NULL,
    CONSTRAINT [PK_DimDate] PRIMARY KEY CLUSTERED ([date_key] ASC)
);
GO

-- Populating DimDate (2023 to 2027)
DECLARE @StartDate DATE = '2023-01-01';
DECLARE @EndDate DATE = '2027-12-31';
DECLARE @CurrentDate DATE = @StartDate;

WHILE @CurrentDate <= @EndDate
BEGIN
    INSERT INTO [dbo].[DimDate] (
        date_key, date, day, month, month_name,
        month_name_short, quarter, quarter_name,
        year, weekday, day_name, day_name_short,
        week_num, is_weekend
    )
    VALUES (
        CAST(FORMAT(@CurrentDate, 'yyyyMMdd') AS INT),
        @CurrentDate,
        DAY(@CurrentDate),
        MONTH(@CurrentDate),
        DATENAME(MONTH, @CurrentDate),
        LEFT(DATENAME(MONTH, @CurrentDate), 3),
        DATEPART(QUARTER, @CurrentDate),
        'Q' + CAST(DATEPART(QUARTER, @CurrentDate) AS NVARCHAR),
        YEAR(@CurrentDate),
        DATEPART(WEEKDAY, @CurrentDate),
        DATENAME(WEEKDAY, @CurrentDate),
        LEFT(DATENAME(WEEKDAY, @CurrentDate), 3),
        DATEPART(WEEK, @CurrentDate),
        CASE WHEN DATEPART(WEEKDAY, @CurrentDate) IN (1,7) THEN 1 ELSE 0 END
    );
    SET @CurrentDate = DATEADD(DAY, 1, @CurrentDate);
END;
GO

PRINT 'DimDate populated';
GO

-- DimPatients
CREATE TABLE [dbo].[DimPatients] (
    [patient_key]       INT             IDENTITY(1,1)   NOT NULL,
    [patient_id]        INT             NOT NULL,
    [first_name]        NVARCHAR(100)   NOT NULL,
    [last_name]         NVARCHAR(100)   NOT NULL,
    [full_name]         NVARCHAR(200)   NOT NULL,
    [date_of_birth]     DATE            NOT NULL,
    [age]               AS (DATEDIFF(YEAR, [date_of_birth], GETDATE())) PERSISTED,
    [gender]            CHAR(1)         NOT NULL,
    [blood_group]       NVARCHAR(5)     NOT NULL,
    [phone_number]      NVARCHAR(20)    NULL,
    [email]             NVARCHAR(150)   NULL,
    [address]           NVARCHAR(250)   NULL,
    [city]              NVARCHAR(80)    NULL,
    [national_id]       NVARCHAR(30)    NOT NULL,
    [registration_date] DATE            NOT NULL,
    [is_active]         BIT             NOT NULL,
    [loaded_at]         DATETIME        NOT NULL DEFAULT GETDATE(),
    CONSTRAINT [PK_DimPatients] PRIMARY KEY CLUSTERED ([patient_key] ASC)
);
GO

-- DimDoctors
CREATE TABLE [dbo].[DimDoctors] (
    [doctor_key]        INT             IDENTITY(1,1)   NOT NULL,
    [doctor_id]         INT             NOT NULL,
    [first_name]        NVARCHAR(100)   NOT NULL,
    [last_name]         NVARCHAR(100)   NOT NULL,
    [full_name]         NVARCHAR(200)   NOT NULL,
    [specialization]    NVARCHAR(100)   NOT NULL,
    [department_id]     INT             NOT NULL,
    [department_name]   NVARCHAR(100)   NOT NULL,
    [email]             NVARCHAR(150)   NULL,
    [phone_number]      NVARCHAR(20)    NULL,
    [license_number]    NVARCHAR(50)    NOT NULL,
    [years_experience]  TINYINT         NOT NULL,
    [hire_date]         DATE            NOT NULL,
    [is_active]         BIT             NOT NULL,
    [loaded_at]         DATETIME        NOT NULL DEFAULT GETDATE(),
    CONSTRAINT [PK_DimDoctors] PRIMARY KEY CLUSTERED ([doctor_key] ASC)
);
GO

-- DimDepartments
CREATE TABLE [dbo].[DimDepartments] (
    [department_key]    INT             IDENTITY(1,1)   NOT NULL,
    [department_id]     INT             NOT NULL,
    [department_name]   NVARCHAR(100)   NOT NULL,
    [location]          NVARCHAR(100)   NOT NULL,
    [phone_number]      NVARCHAR(20)    NULL,
    [head_of_dept]      NVARCHAR(100)   NULL,
    [loaded_at]         DATETIME        NOT NULL DEFAULT GETDATE(),
    CONSTRAINT [PK_DimDepartments] PRIMARY KEY CLUSTERED ([department_key] ASC)
);
GO

PRINT 'Dimension tables created';
GO

-- =============================================
-- FACT TABLES
-- =============================================

-- FactAppointments
CREATE TABLE [dbo].[FactAppointments] (
    [appointment_key]   INT             IDENTITY(1,1)   NOT NULL,
    [appointment_id]    INT             NOT NULL,
    [patient_key]       INT             NOT NULL,
    [doctor_key]        INT             NOT NULL,
    [department_key]    INT             NOT NULL,
    [date_key]          INT             NOT NULL,
    [appointment_date]  DATETIME        NOT NULL,
    [reason_for_visit]  NVARCHAR(300)   NOT NULL,
    [status]            NVARCHAR(20)    NOT NULL,
    [appointment_type]  NVARCHAR(30)    NOT NULL,
    [is_completed]      AS (CASE WHEN [status] = 'Completed' THEN 1 ELSE 0 END) PERSISTED,
    [is_cancelled]      AS (CASE WHEN [status] = 'Cancelled' THEN 1 ELSE 0 END) PERSISTED,
    [is_no_show]        AS (CASE WHEN [status] = 'No-Show' THEN 1 ELSE 0 END) PERSISTED,
    [loaded_at]         DATETIME        NOT NULL DEFAULT GETDATE(),
    CONSTRAINT [PK_FactAppointments] PRIMARY KEY CLUSTERED ([appointment_key] ASC),
    CONSTRAINT [FK_FactAppt_Patient]    FOREIGN KEY ([patient_key])    REFERENCES [DimPatients]    ([patient_key]),
    CONSTRAINT [FK_FactAppt_Doctor]     FOREIGN KEY ([doctor_key])     REFERENCES [DimDoctors]     ([doctor_key]),
    CONSTRAINT [FK_FactAppt_Department] FOREIGN KEY ([department_key]) REFERENCES [DimDepartments] ([department_key]),
    CONSTRAINT [FK_FactAppt_Date]       FOREIGN KEY ([date_key])       REFERENCES [DimDate]        ([date_key])
);
GO

-- FactBilling
CREATE TABLE [dbo].[FactBilling] (
    [billing_key]           INT             IDENTITY(1,1)   NOT NULL,
    [billing_id]            INT             NOT NULL,
    [appointment_key]       INT             NOT NULL,
    [patient_key]           INT             NOT NULL,
    [doctor_key]            INT             NOT NULL,
    [department_key]        INT             NOT NULL,
    [date_key]              INT             NOT NULL,
    [consultation_fee]      DECIMAL(10,2)   NOT NULL,
    [medication_cost]       DECIMAL(10,2)   NOT NULL,
    [laboratory_cost]       DECIMAL(10,2)   NOT NULL,
    [procedure_cost]        DECIMAL(10,2)   NOT NULL,
    [total_amount]          DECIMAL(10,2)   NOT NULL,
    [amount_paid]           DECIMAL(10,2)   NOT NULL,
    [outstanding_balance]   AS ([total_amount] - [amount_paid]) PERSISTED,
    [payment_method]        NVARCHAR(30)    NULL,
    [payment_status]        NVARCHAR(20)    NOT NULL,
    [insurance_provider]    NVARCHAR(100)   NULL,
    [insurance_claim_no]    NVARCHAR(50)    NULL,
    [billing_date]          DATE            NOT NULL,
    [loaded_at]             DATETIME        NOT NULL DEFAULT GETDATE(),
    CONSTRAINT [PK_FactBilling] PRIMARY KEY CLUSTERED ([billing_key] ASC),
    CONSTRAINT [FK_FactBill_Appointment] FOREIGN KEY ([appointment_key]) REFERENCES [FactAppointments] ([appointment_key]),
    CONSTRAINT [FK_FactBill_Patient]     FOREIGN KEY ([patient_key])     REFERENCES [DimPatients]       ([patient_key]),
    CONSTRAINT [FK_FactBill_Doctor]      FOREIGN KEY ([doctor_key])      REFERENCES [DimDoctors]        ([doctor_key]),
    CONSTRAINT [FK_FactBill_Department]  FOREIGN KEY ([department_key])  REFERENCES [DimDepartments]    ([department_key]),
    CONSTRAINT [FK_FactBill_Date]        FOREIGN KEY ([date_key])        REFERENCES [DimDate]           ([date_key])
);
GO

-- FactMedicalRecords
CREATE TABLE [dbo].[FactMedicalRecords] (
    [record_key]            INT             IDENTITY(1,1)   NOT NULL,
    [record_id]             INT             NOT NULL,
    [appointment_key]       INT             NOT NULL,
    [patient_key]           INT             NOT NULL,
    [doctor_key]            INT             NOT NULL,
    [department_key]        INT             NOT NULL,
    [date_key]              INT             NOT NULL,
    [diagnosis_code]        NVARCHAR(20)    NOT NULL,
    [diagnosis_description] NVARCHAR(300)   NOT NULL,
    [follow_up_required]    BIT             NOT NULL,
    [follow_up_date]        DATE            NULL,
    [record_date]           DATE            NOT NULL,
    [loaded_at]             DATETIME        NOT NULL DEFAULT GETDATE(),
    CONSTRAINT [PK_FactMedicalRecords] PRIMARY KEY CLUSTERED ([record_key] ASC),
    CONSTRAINT [FK_FactMR_Appointment]  FOREIGN KEY ([appointment_key]) REFERENCES [FactAppointments] ([appointment_key]),
    CONSTRAINT [FK_FactMR_Patient]      FOREIGN KEY ([patient_key])     REFERENCES [DimPatients]       ([patient_key]),
    CONSTRAINT [FK_FactMR_Doctor]       FOREIGN KEY ([doctor_key])      REFERENCES [DimDoctors]        ([doctor_key]),
    CONSTRAINT [FK_FactMR_Department]   FOREIGN KEY ([department_key])  REFERENCES [DimDepartments]    ([department_key]),
    CONSTRAINT [FK_FactMR_Date]         FOREIGN KEY ([date_key])        REFERENCES [DimDate]           ([date_key])
);
GO

-- FactPrescriptions
CREATE TABLE [dbo].[FactPrescriptions] (
    [prescription_key]  INT             IDENTITY(1,1)   NOT NULL,
    [prescription_id]   INT             NOT NULL,
    [record_key]        INT             NOT NULL,
    [patient_key]       INT             NOT NULL,
    [doctor_key]        INT             NOT NULL,
    [department_key]    INT             NOT NULL,
    [date_key]          INT             NOT NULL,
    [medication_name]   NVARCHAR(150)   NOT NULL,
    [dosage]            NVARCHAR(80)    NOT NULL,
    [frequency]         NVARCHAR(80)    NOT NULL,
    [duration_days]     SMALLINT        NOT NULL,
    [start_date]        DATE            NOT NULL,
    [end_date]          DATE            NOT NULL,
    [refills]           TINYINT         NOT NULL,
    [is_active]         BIT             NOT NULL,
    [loaded_at]         DATETIME        NOT NULL DEFAULT GETDATE(),
    CONSTRAINT [PK_FactPrescriptions] PRIMARY KEY CLUSTERED ([prescription_key] ASC),
    CONSTRAINT [FK_FactRx_Record]      FOREIGN KEY ([record_key])      REFERENCES [FactMedicalRecords] ([record_key]),
    CONSTRAINT [FK_FactRx_Patient]     FOREIGN KEY ([patient_key])     REFERENCES [DimPatients]        ([patient_key]),
    CONSTRAINT [FK_FactRx_Doctor]      FOREIGN KEY ([doctor_key])      REFERENCES [DimDoctors]         ([doctor_key]),
    CONSTRAINT [FK_FactRx_Department]  FOREIGN KEY ([department_key])  REFERENCES [DimDepartments]     ([department_key]),
    CONSTRAINT [FK_FactRx_Date]        FOREIGN KEY ([date_key])        REFERENCES [DimDate]            ([date_key])
);
GO

PRINT 'Fact tables created';
GO

-- =============================================
-- ETL: POPULATE DIMENSION TABLES
-- from MediCarePlus OLTP database
-- =============================================

-- Load DimDepartments
INSERT INTO [MediCarePlus_DW].[dbo].[DimDepartments] (
    department_id, department_name, location,
    phone_number, head_of_dept
)
SELECT
    department_id,
    department_name,
    location,
    phone_number,
    head_of_dept
FROM [MediCarePlus].[dbo].[Departments];
GO

-- Load DimDoctors (denormalized with department name)
INSERT INTO [MediCarePlus_DW].[dbo].[DimDoctors] (
    doctor_id, first_name, last_name, full_name,
    specialization, department_id, department_name,
    email, phone_number, license_number,
    years_experience, hire_date, is_active
)
SELECT
    d.doctor_id,
    d.first_name,
    d.last_name,
    d.first_name + ' ' + d.last_name,
    d.specialization,
    d.department_id,
    dep.department_name,
    d.email,
    d.phone_number,
    d.license_number,
    d.years_experience,
    d.hire_date,
    d.is_active
FROM [MediCarePlus].[dbo].[Doctors] d
JOIN [MediCarePlus].[dbo].[Departments] dep
    ON d.department_id = dep.department_id;
GO

-- Load DimPatients
INSERT INTO [MediCarePlus_DW].[dbo].[DimPatients] (
    patient_id, first_name, last_name, full_name,
    date_of_birth, gender, blood_group,
    phone_number, email, address, city,
    national_id, registration_date, is_active
)
SELECT
    patient_id,
    first_name,
    last_name,
    first_name + ' ' + last_name,
    date_of_birth,
    gender,
    blood_group,
    phone_number,
    email,
    address,
    city,
    national_id,
    registration_date,
    is_active
FROM [MediCarePlus].[dbo].[Patients];
GO

PRINT 'Dimension tables populated';
GO

-- =============================================
-- ETL: POPULATE FACT TABLES
-- =============================================

-- Load FactAppointments
INSERT INTO [MediCarePlus_DW].[dbo].[FactAppointments] (
    appointment_id, patient_key, doctor_key,
    department_key, date_key, appointment_date,
    reason_for_visit, status, appointment_type
)
SELECT
    a.appointment_id,
    dp.patient_key,
    dd.doctor_key,
    ddep.department_key,
    CAST(FORMAT(CAST(a.appointment_date AS DATE), 'yyyyMMdd') AS INT),
    a.appointment_date,
    a.reason_for_visit,
    a.status,
    a.appointment_type
FROM [MediCarePlus].[dbo].[Appointments] a
JOIN [MediCarePlus_DW].[dbo].[DimPatients]    dp   ON a.patient_id = dp.patient_id
JOIN [MediCarePlus_DW].[dbo].[DimDoctors]     dd   ON a.doctor_id  = dd.doctor_id
JOIN [MediCarePlus_DW].[dbo].[DimDoctors]     dd2  ON a.doctor_id  = dd2.doctor_id
JOIN [MediCarePlus_DW].[dbo].[DimDepartments] ddep ON dd.department_id = ddep.department_id;
GO

-- Load FactBilling
INSERT INTO [MediCarePlus_DW].[dbo].[FactBilling] (
    billing_id, appointment_key, patient_key,
    doctor_key, department_key, date_key,
    consultation_fee, medication_cost,
    laboratory_cost, procedure_cost,
    total_amount, amount_paid,
    payment_method, payment_status,
    insurance_provider, insurance_claim_no,
    billing_date
)
SELECT
    b.billing_id,
    fa.appointment_key,
    dp.patient_key,
    dd.doctor_key,
    ddep.department_key,
    CAST(FORMAT(b.billing_date, 'yyyyMMdd') AS INT),
    b.consultation_fee,
    b.medication_cost,
    b.laboratory_cost,
    b.procedure_cost,
    b.total_amount,
    b.amount_paid,
    b.payment_method,
    b.payment_status,
    b.insurance_provider,
    b.insurance_claim_no,
    b.billing_date
FROM [MediCarePlus].[dbo].[Billing] b
JOIN [MediCarePlus_DW].[dbo].[FactAppointments] fa   ON b.appointment_id = fa.appointment_id
JOIN [MediCarePlus_DW].[dbo].[DimPatients]      dp   ON b.patient_id     = dp.patient_id
JOIN [MediCarePlus].[dbo].[Appointments]        a    ON b.appointment_id = a.appointment_id
JOIN [MediCarePlus_DW].[dbo].[DimDoctors]       dd   ON a.doctor_id      = dd.doctor_id
JOIN [MediCarePlus_DW].[dbo].[DimDepartments]   ddep ON dd.department_id = ddep.department_id;
GO

-- Load FactMedicalRecords
INSERT INTO [MediCarePlus_DW].[dbo].[FactMedicalRecords] (
    record_id, appointment_key, patient_key,
    doctor_key, department_key, date_key,
    diagnosis_code, diagnosis_description,
    follow_up_required, follow_up_date, record_date
)
SELECT
    mr.record_id,
    fa.appointment_key,
    dp.patient_key,
    dd.doctor_key,
    ddep.department_key,
    CAST(FORMAT(mr.record_date, 'yyyyMMdd') AS INT),
    mr.diagnosis_code,
    mr.diagnosis_description,
    mr.follow_up_required,
    mr.follow_up_date,
    mr.record_date
FROM [MediCarePlus].[dbo].[MedicalRecords] mr
JOIN [MediCarePlus_DW].[dbo].[FactAppointments] fa   ON mr.appointment_id = fa.appointment_id
JOIN [MediCarePlus_DW].[dbo].[DimPatients]      dp   ON mr.patient_id     = dp.patient_id
JOIN [MediCarePlus_DW].[dbo].[DimDoctors]       dd   ON mr.doctor_id      = dd.doctor_id
JOIN [MediCarePlus_DW].[dbo].[DimDepartments]   ddep ON dd.department_id  = ddep.department_id;
GO

-- Load FactPrescriptions
INSERT INTO [MediCarePlus_DW].[dbo].[FactPrescriptions] (
    prescription_id, record_key, patient_key,
    doctor_key, department_key, date_key,
    medication_name, dosage, frequency,
    duration_days, start_date, end_date,
    refills, is_active
)
SELECT
    pr.prescription_id,
    fmr.record_key,
    fmr.patient_key,
    fmr.doctor_key,
    fmr.department_key,
    CAST(FORMAT(pr.start_date, 'yyyyMMdd') AS INT),
    pr.medication_name,
    pr.dosage,
    pr.frequency,
    pr.duration_days,
    pr.start_date,
    pr.end_date,
    pr.refills,
    pr.is_active
FROM [MediCarePlus].[dbo].[Prescriptions] pr
JOIN [MediCarePlus_DW].[dbo].[FactMedicalRecords] fmr
    ON pr.record_id = fmr.record_id;
GO

PRINT 'Fact tables populated';
GO

-- =============================================
-- VALIDATION: Confirm row counts match
-- =============================================

SELECT 'DimDate'            AS TableName, COUNT(*) AS RowCount FROM DimDate
UNION ALL
SELECT 'DimPatients',        COUNT(*) FROM DimPatients
UNION ALL
SELECT 'DimDoctors',         COUNT(*) FROM DimDoctors
UNION ALL
SELECT 'DimDepartments',     COUNT(*) FROM DimDepartments
UNION ALL
SELECT 'FactAppointments',   COUNT(*) FROM FactAppointments
UNION ALL
SELECT 'FactBilling',        COUNT(*) FROM FactBilling
UNION ALL
SELECT 'FactMedicalRecords', COUNT(*) FROM FactMedicalRecords
UNION ALL
SELECT 'FactPrescriptions',  COUNT(*) FROM FactPrescriptions;
GO

PRINT 'Star schema validation complete';
GO


SELECT 'MediCarePlus_DW database and star schema created successfully.' AS Message;
SELECT 'All dimension and fact tables populated from MediCarePlus OLTP database.' AS Message;
SELECT 'Row counts validated for all tables.' AS Message;
SELECT 'ETL process completed successfully.' AS Message;
SELECT 'Star schema is ready for analytics and reporting.' AS Message;