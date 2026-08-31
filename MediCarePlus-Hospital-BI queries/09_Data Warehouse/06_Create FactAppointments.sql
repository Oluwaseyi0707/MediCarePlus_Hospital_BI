USE MediCarePlus_DW;
GO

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
    [is_no_show]        AS (CASE WHEN [status] = 'No-Show'   THEN 1 ELSE 0 END) PERSISTED,
    [loaded_at]         DATETIME        NOT NULL DEFAULT GETDATE(),
    CONSTRAINT [PK_FactAppointments]    PRIMARY KEY CLUSTERED ([appointment_key] ASC),
    CONSTRAINT [FK_FactAppt_Patient]    FOREIGN KEY ([patient_key])    REFERENCES [DimPatients]   ([patient_key]),
    CONSTRAINT [FK_FactAppt_Doctor]     FOREIGN KEY ([doctor_key])     REFERENCES [DimDoctors]     ([doctor_key]),
    CONSTRAINT [FK_FactAppt_Department] FOREIGN KEY ([department_key]) REFERENCES [DimDepartments] ([department_key]),
    CONSTRAINT [FK_FactAppt_Date]       FOREIGN KEY ([date_key])       REFERENCES [DimDate]        ([date_key])
);
GO

PRINT 'FactAppointments created';
GO