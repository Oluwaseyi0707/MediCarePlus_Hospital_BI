-------------------------------------------------------------
--===============| MediCare Plus |===============--
--  CREATE Appointments TABLE
-------------------------------------------------------------

USE MediCarePlus;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Appointments](
    [appointment_id]        INT             IDENTITY(1,1)   NOT NULL,
    [patient_id]            INT             NOT NULL,
    [doctor_id]             INT             NOT NULL,
    [appointment_date]      DATETIME        NOT NULL,
    [reason_for_visit]      NVARCHAR(300)   NOT NULL,
    [status]                NVARCHAR(20)    NOT NULL DEFAULT 'Scheduled',
    [appointment_type]      NVARCHAR(30)    NOT NULL DEFAULT 'In-Person',
    [notes]                 NVARCHAR(500)   NULL,
    [created_at]            DATETIME        NOT NULL DEFAULT GETDATE(),
    -- PK
    CONSTRAINT [PK_Appointments] PRIMARY KEY CLUSTERED ([appointment_id] ASC),
    -- FK
    CONSTRAINT [FK_Appointments_Patients] FOREIGN KEY ([patient_id])
        REFERENCES [dbo].[Patients] ([patient_id]),
    CONSTRAINT [FK_Appointments_Doctors]  FOREIGN KEY ([doctor_id])
        REFERENCES [dbo].[Doctors] ([doctor_id]),
    -- Check
    CONSTRAINT [CK_Appointments_Status] CHECK ([status] IN
        ('Scheduled', 'Completed', 'Cancelled', 'No-Show', 'Rescheduled')),
    CONSTRAINT [CK_Appointments_Type]   CHECK ([appointment_type] IN
        ('In-Person', 'Telemedicine', 'Follow-Up', 'Emergency'))
) ON [PRIMARY]
GO

-- Index for patient appointment history
CREATE NONCLUSTERED INDEX [IX_Appointments_PatientID]
ON [dbo].[Appointments] ([patient_id]);
GO

-- Index for doctor schedule queries
CREATE NONCLUSTERED INDEX [IX_Appointments_DoctorID]
ON [dbo].[Appointments] ([doctor_id]);
GO

-- Index for date-range queries (crucial for reporting)
CREATE NONCLUSTERED INDEX [IX_Appointments_Date]
ON [dbo].[Appointments] ([appointment_date]);
GO

-- Composite index for status + date analytics
CREATE NONCLUSTERED INDEX [IX_Appointments_Status_Date]
ON [dbo].[Appointments] ([status], [appointment_date]);
GO

PRINT 'Table created: Appointments'
GO
