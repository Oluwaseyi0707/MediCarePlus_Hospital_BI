-------------------------------------------------------------
--===============| MediCare Plus |===============--
--  CREATE Billing TABLE
-------------------------------------------------------------

USE MediCarePlus;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Billing](
    [billing_id]            INT             IDENTITY(1,1)   NOT NULL,
    [patient_id]            INT             NOT NULL,
    [appointment_id]        INT             NOT NULL,
    [consultation_fee]      DECIMAL(10,2)   NOT NULL,
    [medication_cost]       DECIMAL(10,2)   NOT NULL DEFAULT 0,
    [laboratory_cost]       DECIMAL(10,2)   NOT NULL DEFAULT 0,
    [procedure_cost]        DECIMAL(10,2)   NOT NULL DEFAULT 0,
    [total_amount]          AS ([consultation_fee] + [medication_cost] +
                               [laboratory_cost] + [procedure_cost]) PERSISTED,
    [amount_paid]           DECIMAL(10,2)   NOT NULL DEFAULT 0,
    [payment_method]        NVARCHAR(30)    NULL,
    [payment_status]        NVARCHAR(20)    NOT NULL DEFAULT 'Pending',
    [insurance_provider]    NVARCHAR(100)   NULL,
    [insurance_claim_no]    NVARCHAR(50)    NULL,
    [billing_date]          DATE            NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    [created_at]            DATETIME        NOT NULL DEFAULT GETDATE(),
    -- PK
    CONSTRAINT [PK_Billing] PRIMARY KEY CLUSTERED ([billing_id] ASC),
    -- FK
    CONSTRAINT [FK_Billing_Patients]     FOREIGN KEY ([patient_id])
        REFERENCES [dbo].[Patients] ([patient_id]),
    CONSTRAINT [FK_Billing_Appointments] FOREIGN KEY ([appointment_id])
        REFERENCES [dbo].[Appointments] ([appointment_id]),
    -- Check
    CONSTRAINT [CK_Billing_ConsultationFee] CHECK ([consultation_fee] > 0),
    CONSTRAINT [CK_Billing_MedicationCost]  CHECK ([medication_cost] >= 0),
    CONSTRAINT [CK_Billing_LaboratoryCost]  CHECK ([laboratory_cost] >= 0),
    CONSTRAINT [CK_Billing_ProcedureCost]   CHECK ([procedure_cost] >= 0),
    CONSTRAINT [CK_Billing_AmountPaid]      CHECK ([amount_paid] >= 0),
    CONSTRAINT [CK_Billing_PaymentMethod]   CHECK ([payment_method] IN
        ('Cash', 'Card', 'Bank Transfer', 'Insurance', 'Mobile Money') OR [payment_method] IS NULL),
    CONSTRAINT [CK_Billing_PaymentStatus]   CHECK ([payment_status] IN
        ('Pending', 'Paid', 'Partially Paid', 'Waived', 'Overdue'))
) ON [PRIMARY]
GO

-- Index for patient billing history
CREATE NONCLUSTERED INDEX [IX_Billing_PatientID]
ON [dbo].[Billing] ([patient_id]);
GO

-- Index for payment status reporting
CREATE NONCLUSTERED INDEX [IX_Billing_PaymentStatus]
ON [dbo].[Billing] ([payment_status]);
GO

-- Index for date-based revenue analysis
CREATE NONCLUSTERED INDEX [IX_Billing_BillingDate]
ON [dbo].[Billing] ([billing_date]);
GO

-- Composite covering index for revenue analytics
CREATE NONCLUSTERED INDEX [IX_Billing_Status_Date_Amounts]
ON [dbo].[Billing] ([payment_status], [billing_date])
INCLUDE ([total_amount], [amount_paid]);
GO

PRINT 'Table created: Billing'
GO
