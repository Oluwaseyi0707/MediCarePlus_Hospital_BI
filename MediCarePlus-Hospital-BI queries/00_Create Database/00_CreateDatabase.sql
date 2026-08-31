-------------------------------------------------------------
--===============| MediCare Plus |===============--
--Create Database
-------------------------------------------------------------

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'MediCarePlus')
BEGIN
    ALTER DATABASE MediCarePlus SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE MediCarePlus;
    PRINT 'Existing MediCarePlus database dropped.';
END
GO

CREATE DATABASE MediCarePlus;
GO

USE MediCarePlus;
GO

PRINT '================================================'
PRINT 'MediCarePlus Database Created Successfully!'
PRINT '================================================'
GO
