-------------------------------------------------------------
--===============| MediCare Plus |===============--
-- CREATE Doctors TABLE
-------------------------------------------------------------

USE MediCarePlus;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Doctors](
    [doctor_id]         INT             IDENTITY(1,1)   NOT NULL,
    [first_name]        NVARCHAR(100)   NOT NULL,
    [last_name]         NVARCHAR(100)   NOT NULL,
    [specialization]    NVARCHAR(100)   NOT NULL,
    [department_id]     INT             NOT NULL,
    [email]             NVARCHAR(150)   NULL,
    [phone_number]      NVARCHAR(20)    NULL,
    [license_number]    NVARCHAR(50)    NOT NULL,
    [years_experience]  TINYINT         NOT NULL DEFAULT 0,
    [hire_date]         DATE            NOT NULL,
    [is_active]         BIT             NOT NULL DEFAULT 1,
    [created_at]        DATETIME        NOT NULL DEFAULT GETDATE(),
    -- PK
    CONSTRAINT [PK_Doctors] PRIMARY KEY CLUSTERED ([doctor_id] ASC),
    -- FK
    CONSTRAINT [FK_Doctors_Departments] FOREIGN KEY ([department_id])
        REFERENCES [dbo].[Departments] ([department_id]),
    -- Unique
    CONSTRAINT [UQ_Doctors_Email]       UNIQUE ([email]),
    CONSTRAINT [UQ_Doctors_License]     UNIQUE ([license_number]),
    -- Check
    CONSTRAINT [CK_Doctors_Experience]  CHECK ([years_experience] >= 0 AND [years_experience] <= 60)
) ON [PRIMARY]
GO

-- Index for specialization searches
CREATE NONCLUSTERED INDEX [IX_Doctors_Specialization]
ON [dbo].[Doctors] ([specialization]);
GO

-- Index for department-based queries
CREATE NONCLUSTERED INDEX [IX_Doctors_DepartmentID]
ON [dbo].[Doctors] ([department_id]);
GO

-- Index for full name lookups
CREATE NONCLUSTERED INDEX [IX_Doctors_Name]
ON [dbo].[Doctors] ([last_name], [first_name]);
GO

PRINT 'Table created: Doctors'
GO
