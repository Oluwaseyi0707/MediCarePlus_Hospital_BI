-------------------------------------------------------------
--===============| MediCare Plus |===============--
--   CREATE Prescriptions TABLE
-------------------------------------------------------------

USE MediCarePlus;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Prescriptions](
    [prescription_id]   INT             IDENTITY(1,1)   NOT NULL,
    [record_id]         INT             NOT NULL,
    [medication_name]   NVARCHAR(150)   NOT NULL,
    [dosage]            NVARCHAR(80)    NOT NULL,
    [frequency]         NVARCHAR(80)    NOT NULL,
    [duration_days]     SMALLINT        NOT NULL,
    [start_date]        DATE            NOT NULL,
    [end_date]          AS (DATEADD(DAY, [duration_days] -1, [start_date])) PERSISTED,
    [refills]           TINYINT         NOT NULL DEFAULT 0,
    [instructions]      NVARCHAR(500)   NULL,
    [is_active]         BIT             NOT NULL DEFAULT 1,
    [created_at]        DATETIME        NOT NULL DEFAULT GETDATE(),
    -- PK
    CONSTRAINT [PK_Prescriptions] PRIMARY KEY CLUSTERED ([prescription_id] ASC),
    CONSTRAINT [FK_Prescriptions_Records]  FOREIGN KEY ([record_id])
        REFERENCES [dbo].[MedicalRecords] ([record_id]),
    -- Check
    CONSTRAINT [CK_Prescriptions_Duration] CHECK ([duration_days] > 0 AND [duration_days] <= 365),
    CONSTRAINT [CK_Prescriptions_Refills]  CHECK ([refills] >= 0 AND [refills] <= 12)
) ON [PRIMARY]
GO

-- Index for medication name analysis
CREATE NONCLUSTERED INDEX [IX_Prescriptions_MedicationName]
ON [dbo].[Prescriptions] ([medication_name]);
GO

-- Index for active prescription filtering
CREATE NONCLUSTERED INDEX [IX_Prescriptions_IsActive_EndDate]
ON [dbo].[Prescriptions] ([is_active], [end_date]);
GO

PRINT 'Table created: Prescriptions'
GO
