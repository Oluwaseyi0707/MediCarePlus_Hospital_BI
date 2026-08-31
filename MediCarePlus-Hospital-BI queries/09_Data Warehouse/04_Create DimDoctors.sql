USE MediCarePlus_DW;
GO

CREATE TABLE [dbo].[DimDoctors] (
    [doctor_key]        INT             IDENTITY(1,1)   NOT NULL,
    [doctor_id]         INT             NOT NULL,
    [first_name]        NVARCHAR(100)   NOT NULL,
    [last_name]         NVARCHAR(100)   NOT NULL,
    [full_name]         NVARCHAR(200)   NOT NULL,
    [specialization]    NVARCHAR(100)   NOT NULL,
    [department_id]     INT             NOT NULL,
    [department_name]   NVARCHAR(100)   NOT NULL,
    [email]             NVARCHAR(150)   NULL,
    [phone_number]      NVARCHAR(20)    NULL,
    [license_number]    NVARCHAR(50)    NOT NULL,
    [years_experience]  TINYINT         NOT NULL,
    [hire_date]         DATE            NOT NULL,
    [is_active]         BIT             NOT NULL,
    [loaded_at]         DATETIME        NOT NULL DEFAULT GETDATE(),
    CONSTRAINT [PK_DimDoctors] PRIMARY KEY CLUSTERED ([doctor_key] ASC)
);
GO

PRINT 'DimDoctors created';
GO