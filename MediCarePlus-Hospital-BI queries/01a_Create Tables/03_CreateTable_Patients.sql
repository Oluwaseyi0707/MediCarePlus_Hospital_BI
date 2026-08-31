-------------------------------------------------------------
--===============| MediCare Plus |===============--
--  CREATE Patients TABLE
-------------------------------------------------------------

USE MediCarePlus;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Patients](
    [patient_id]            INT             IDENTITY(1,1)   NOT NULL,
    [first_name]            NVARCHAR(100)   NOT NULL,
    [last_name]             NVARCHAR(100)   NOT NULL,
    [date_of_birth]         DATE            NOT NULL,
    [gender]                CHAR(1)         NOT NULL,
    [blood_group]           NVARCHAR(5)     NOT NULL,
    [phone_number]          NVARCHAR(20)    NULL,
    [email]                 NVARCHAR(150)   NULL,
    [address]               NVARCHAR(250)   NULL,
    [city]                  NVARCHAR(80)    NULL,
    [national_id]           NVARCHAR(30)    NOT NULL,
    [registration_date]     DATE            NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    [is_active]             BIT             NOT NULL DEFAULT 1,
    [emergency_contact]     NVARCHAR(100)   NULL,
    [emergency_phone]       NVARCHAR(20)    NULL,
    [created_at]            DATETIME        NOT NULL DEFAULT GETDATE(),
    -- PK
    CONSTRAINT [PK_Patients] PRIMARY KEY CLUSTERED ([patient_id] ASC),
    -- Unique
    CONSTRAINT [UQ_Patients_NationalID] UNIQUE ([national_id]),
    -- Check
    CONSTRAINT [CK_Patients_Gender]     CHECK ([gender] IN ('M', 'F')),
    CONSTRAINT [CK_Patients_BloodGroup] CHECK ([blood_group] IN ('A+','A-','B+','B-','AB+','AB-','O+','O-')),
    CONSTRAINT [CK_Patients_DOB]        CHECK ([date_of_birth] < CAST(GETDATE() AS DATE))
) ON [PRIMARY]
GO

-- Index for name-based searches
CREATE NONCLUSTERED INDEX [IX_Patients_Name]
ON [dbo].[Patients] ([last_name], [first_name]);
GO

-- Index for age-based filtering (key for assignment queries)
CREATE NONCLUSTERED INDEX [IX_Patients_DOB]
ON [dbo].[Patients] ([date_of_birth]);
GO

-- Index for city-based analysis
CREATE NONCLUSTERED INDEX [IX_Patients_City]
ON [dbo].[Patients] ([city]);
GO

PRINT 'Table created: Patients'
GO
