USE MediCarePlus_DW;
GO

CREATE TABLE [dbo].[DimPatients] (
    [patient_key]       INT             IDENTITY(1,1)   NOT NULL,
    [patient_id]        INT             NOT NULL,
    [first_name]        NVARCHAR(100)   NOT NULL,
    [last_name]         NVARCHAR(100)   NOT NULL,
    [full_name]         NVARCHAR(200)   NOT NULL,
    [date_of_birth]     DATE            NOT NULL,
    [age]               AS (DATEDIFF(YEAR, [date_of_birth], GETDATE())),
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

PRINT 'DimPatients created';
GO