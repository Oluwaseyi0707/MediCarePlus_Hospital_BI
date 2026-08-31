USE MediCarePlus_DW;
GO

CREATE TABLE [dbo].[DimDepartments] (
    [department_key]    INT             IDENTITY(1,1)   NOT NULL,
    [department_id]     INT             NOT NULL,
    [department_name]   NVARCHAR(100)   NOT NULL,
    [location]          NVARCHAR(100)   NOT NULL,
    [phone_number]      NVARCHAR(20)    NULL,
    [head_of_dept]      NVARCHAR(100)   NULL,
    [loaded_at]         DATETIME        NOT NULL DEFAULT GETDATE(),
    CONSTRAINT [PK_DimDepartments] PRIMARY KEY CLUSTERED ([department_key] ASC)
);
GO

PRINT 'DimDepartments created';
GO