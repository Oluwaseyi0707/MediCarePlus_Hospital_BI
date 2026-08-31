-------------------------------------------------------------
--===============| MediCare Plus |===============--
--  CREATE Departments TABLE
-------------------------------------------------------------

USE MediCarePlus;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Departments](
    [department_id]     INT             IDENTITY(1,1)   NOT NULL,
    [department_name]   NVARCHAR(100)   NOT NULL,
    [location]          NVARCHAR(100)   NOT NULL,
    [phone_number]      NVARCHAR(20)    NULL,
    [head_of_dept]      NVARCHAR(100)   NULL,
    [created_at]        DATETIME        NOT NULL DEFAULT GETDATE(),
    -- PK
    CONSTRAINT [PK_Departments] PRIMARY KEY CLUSTERED ([department_id] ASC),
    -- Unique
    CONSTRAINT [UQ_Departments_Name] UNIQUE ([department_name])
) ON [PRIMARY]
GO

-- Index for department name lookups
CREATE NONCLUSTERED INDEX [IX_Departments_Name]
ON [dbo].[Departments] ([department_name]);
GO

PRINT 'Table created: Departments'
GO
