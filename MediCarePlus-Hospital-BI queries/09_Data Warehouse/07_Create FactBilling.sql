USE MediCarePlus_DW;
GO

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
    CONSTRAINT [PK_FactBilling]          PRIMARY KEY CLUSTERED ([billing_key] ASC),
    CONSTRAINT [FK_FactBill_Appointment] FOREIGN KEY ([appointment_key]) REFERENCES [FactAppointments] ([appointment_key]),
    CONSTRAINT [FK_FactBill_Patient]     FOREIGN KEY ([patient_key])     REFERENCES [DimPatients]       ([patient_key]),
    CONSTRAINT [FK_FactBill_Doctor]      FOREIGN KEY ([doctor_key])      REFERENCES [DimDoctors]        ([doctor_key]),
    CONSTRAINT [FK_FactBill_Department]  FOREIGN KEY ([department_key])  REFERENCES [DimDepartments]    ([department_key]),
    CONSTRAINT [FK_FactBill_Date]        FOREIGN KEY ([date_key])        REFERENCES [DimDate]           ([date_key])
);
GO

PRINT 'FactBilling created';
GO