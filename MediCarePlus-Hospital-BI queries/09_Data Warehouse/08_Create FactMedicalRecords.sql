USE MediCarePlus_DW;
GO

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
    CONSTRAINT [PK_FactMedicalRecords]  PRIMARY KEY CLUSTERED ([record_key] ASC),
    CONSTRAINT [FK_FactMR_Appointment]  FOREIGN KEY ([appointment_key]) REFERENCES [FactAppointments] ([appointment_key]),
    CONSTRAINT [FK_FactMR_Patient]      FOREIGN KEY ([patient_key])     REFERENCES [DimPatients]       ([patient_key]),
    CONSTRAINT [FK_FactMR_Doctor]       FOREIGN KEY ([doctor_key])      REFERENCES [DimDoctors]        ([doctor_key]),
    CONSTRAINT [FK_FactMR_Department]   FOREIGN KEY ([department_key])  REFERENCES [DimDepartments]    ([department_key]),
    CONSTRAINT [FK_FactMR_Date]         FOREIGN KEY ([date_key])        REFERENCES [DimDate]           ([date_key])
);
GO

PRINT 'FactMedicalRecords created';
GO