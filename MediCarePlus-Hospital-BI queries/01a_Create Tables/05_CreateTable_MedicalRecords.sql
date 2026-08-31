-------------------------------------------------------------
--===============| MediCare Plus |===============--
--  CREATE MedicalRecords TABLE
-------------------------------------------------------------

USE MediCarePlus;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[MedicalRecords](
    [record_id]             INT             IDENTITY(1,1)   NOT NULL,
    [patient_id]            INT             NOT NULL,
    [doctor_id]             INT             NOT NULL,
    [appointment_id]        INT             NULL,
    [diagnosis_code]        NVARCHAR(20)    NOT NULL,
    [diagnosis_description] NVARCHAR(300)   NOT NULL,
    [clinical_notes]        NVARCHAR(2000)  NOT NULL,
    [observations]          NVARCHAR(1000)  NULL,
    [follow_up_required]    BIT             NOT NULL DEFAULT 0,
    [follow_up_date]        DATE            NULL,
    [record_date]           DATE            NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    [created_at]            DATETIME        NOT NULL DEFAULT GETDATE(),
    -- PK
    CONSTRAINT [PK_MedicalRecords] PRIMARY KEY CLUSTERED ([record_id] ASC),
    -- FK
    CONSTRAINT [FK_MedicalRecords_Patients]     FOREIGN KEY ([patient_id])
        REFERENCES [dbo].[Patients] ([patient_id]),
    CONSTRAINT [FK_MedicalRecords_Doctors]      FOREIGN KEY ([doctor_id])
        REFERENCES [dbo].[Doctors] ([doctor_id]),
    CONSTRAINT [FK_MedicalRecords_Appointments] FOREIGN KEY ([appointment_id])
        REFERENCES [dbo].[Appointments] ([appointment_id])
) ON [PRIMARY]
GO

-- Index for patient record history
CREATE NONCLUSTERED INDEX [IX_MedicalRecords_PatientID]
ON [dbo].[MedicalRecords] ([patient_id]);
GO

-- Index for diagnosis code analysis (key for analytics)
CREATE NONCLUSTERED INDEX [IX_MedicalRecords_DiagnosisCode]
ON [dbo].[MedicalRecords] ([diagnosis_code]);
GO

-- Index for doctor records
CREATE NONCLUSTERED INDEX [IX_MedicalRecords_DoctorID]
ON [dbo].[MedicalRecords] ([doctor_id]);
GO

-- Index for date-based retrieval
CREATE NONCLUSTERED INDEX [IX_MedicalRecords_RecordDate]
ON [dbo].[MedicalRecords] ([record_date]);
GO

PRINT 'Table created: MedicalRecords'
GO
