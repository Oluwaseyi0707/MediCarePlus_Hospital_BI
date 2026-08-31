USE MediCarePlus_DW;
GO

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
    CONSTRAINT [PK_FactPrescriptions]   PRIMARY KEY CLUSTERED ([prescription_key] ASC),
    CONSTRAINT [FK_FactRx_Record]       FOREIGN KEY ([record_key])      REFERENCES [FactMedicalRecords] ([record_key]),
    CONSTRAINT [FK_FactRx_Patient]      FOREIGN KEY ([patient_key])     REFERENCES [DimPatients]        ([patient_key]),
    CONSTRAINT [FK_FactRx_Doctor]       FOREIGN KEY ([doctor_key])      REFERENCES [DimDoctors]         ([doctor_key]),
    CONSTRAINT [FK_FactRx_Department]   FOREIGN KEY ([department_key])  REFERENCES [DimDepartments]     ([department_key]),
    CONSTRAINT [FK_FactRx_Date]         FOREIGN KEY ([date_key])        REFERENCES [DimDate]            ([date_key])
);
GO

PRINT 'FactPrescriptions created';
GO