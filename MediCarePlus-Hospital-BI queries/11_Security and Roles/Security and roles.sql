
-- Implementing role-based access control and data protection
-- =============================================

USE MediCarePlus;
GO

-- =============================================
-- Creating DATABASE ROLES
-- Each role represents a user group
-- with specific access needs
-- =============================================

-- Role 1: Hospital Administrator
-- Full read access to all tables
-- No delete permissions
CREATE ROLE HospitalAdministrator;
GO

-- Role 2: Doctor
-- Can view and update their own
-- appointments and medical records
CREATE ROLE Doctor;
GO

-- Role 3: Nurse
-- Can view patient and appointment data
-- No access to billing
CREATE ROLE Nurse;
GO

-- Role 4: Billing Officer
-- Full access to billing only
-- No access to medical records
CREATE ROLE BillingOfficer;
GO

-- Role 5: Receptionist
-- Can view and manage appointments
-- No access to medical records or billing
CREATE ROLE Receptionist;
GO

-- Role 6: Data Analyst
-- Read-only access to all tables
-- For reporting and analytics
CREATE ROLE DataAnalyst;
GO

-- Role 7: IT Administrator
-- Full access to everything
-- Database maintenance only
CREATE ROLE ITAdministrator;
GO

PRINT 'Database roles created';
GO

-- =============================================
-- Granting Permissions Per Role
-- =============================================

-- HospitalAdministrator permissions
-- Full read on all tables, insert/update
-- but NO delete
GRANT SELECT, INSERT, UPDATE ON Patients         TO HospitalAdministrator;
GRANT SELECT, INSERT, UPDATE ON Doctors          TO HospitalAdministrator;
GRANT SELECT, INSERT, UPDATE ON Departments      TO HospitalAdministrator;
GRANT SELECT, INSERT, UPDATE ON Appointments     TO HospitalAdministrator;
GRANT SELECT, INSERT, UPDATE ON Billing          TO HospitalAdministrator;
GRANT SELECT, INSERT, UPDATE ON MedicalRecords   TO HospitalAdministrator;
GRANT SELECT, INSERT, UPDATE ON Prescriptions    TO HospitalAdministrator;
GO

-- Doctor permissions
-- Can read all patient/appointment data
-- Can insert and update medical records
-- and prescriptions only
-- No access to billing
GRANT SELECT ON Patients         TO Doctor;
GRANT SELECT ON Appointments     TO Doctor;
GRANT SELECT ON Departments      TO Doctor;
GRANT SELECT, INSERT, UPDATE ON MedicalRecords   TO Doctor;
GRANT SELECT, INSERT, UPDATE ON Prescriptions    TO Doctor;
DENY  SELECT ON Billing          TO Doctor;
GO

-- Nurse permissions
-- Read-only on patients and appointments
-- Can update appointment status
-- No billing or medical records
GRANT SELECT ON Patients         TO Nurse;
GRANT SELECT ON Doctors          TO Nurse;
GRANT SELECT ON Departments      TO Nurse;
GRANT SELECT, UPDATE ON Appointments TO Nurse;
DENY  SELECT ON Billing          TO Nurse;
DENY  SELECT ON MedicalRecords   TO Nurse;
DENY  SELECT ON Prescriptions    TO Nurse;
GO

-- BillingOfficer permissions
-- Full access to billing
-- Read access to patients and appointments
-- No medical records or prescriptions
GRANT SELECT, INSERT, UPDATE ON Billing      TO BillingOfficer;
GRANT SELECT ON Patients                     TO BillingOfficer;
GRANT SELECT ON Appointments                 TO BillingOfficer;
DENY  SELECT ON MedicalRecords               TO BillingOfficer;
DENY  SELECT ON Prescriptions                TO BillingOfficer;
GO

-- Receptionist permissions
-- Can manage appointments only
-- No billing, medical records
-- or prescriptions
GRANT SELECT, INSERT, UPDATE ON Appointments TO Receptionist;
GRANT SELECT ON Patients                     TO Receptionist;
GRANT SELECT ON Doctors                      TO Receptionist;
GRANT SELECT ON Departments                  TO Receptionist;
DENY  SELECT ON Billing                      TO Receptionist;
DENY  SELECT ON MedicalRecords               TO Receptionist;
DENY  SELECT ON Prescriptions                TO Receptionist;
GO

-- DataAnalyst permissions
-- Read-only on everything
-- No insert, update or delete
GRANT SELECT ON Patients         TO DataAnalyst;
GRANT SELECT ON Doctors          TO DataAnalyst;
GRANT SELECT ON Departments      TO DataAnalyst;
GRANT SELECT ON Appointments     TO DataAnalyst;
GRANT SELECT ON Billing          TO DataAnalyst;
GRANT SELECT ON MedicalRecords   TO DataAnalyst;
GRANT SELECT ON Prescriptions    TO DataAnalyst;
GO

-- ITAdministrator permissions
-- Full control on everything
GRANT CONTROL ON DATABASE::MediCarePlus TO ITAdministrator;
GO

PRINT 'Role permissions granted';
GO

-- =============================================
-- Creating Database users
-- Sample users assigned to roles
-- =============================================

-- Create logins first at server level
USE master;
GO

CREATE LOGIN AdminUser      WITH PASSWORD = 'Admin@Secure123!';
CREATE LOGIN DrAdeyemi      WITH PASSWORD = 'Doctor@Secure123!';
CREATE LOGIN NurseAmaka     WITH PASSWORD = 'Nurse@Secure123!';
CREATE LOGIN BillingOfficer1 WITH PASSWORD = 'Billing@Secure123!';
CREATE LOGIN ReceptionistA  WITH PASSWORD = 'Recept@Secure123!';
CREATE LOGIN AnalystMhykerl WITH PASSWORD = 'Analyst@Secure123!';
CREATE LOGIN ITAdmin        WITH PASSWORD = 'ITAdmin@Secure123!';
GO

PRINT 'Server logins created';
GO

-- Creating database users mapped to logins
USE MediCarePlus;
GO

CREATE USER AdminUser       FOR LOGIN AdminUser;
CREATE USER DrAdeyemi       FOR LOGIN DrAdeyemi;
CREATE USER NurseAmaka      FOR LOGIN NurseAmaka;
CREATE USER BillingOfficer1 FOR LOGIN BillingOfficer1;
CREATE USER ReceptionistA   FOR LOGIN ReceptionistA;
CREATE USER AnalystMhykerl  FOR LOGIN AnalystMhykerl;
CREATE USER ITAdmin         FOR LOGIN ITAdmin;
GO

PRINT 'Database users created';
GO

-- =============================================
-- Assigning users to roles
-- =============================================

ALTER ROLE HospitalAdministrator ADD MEMBER AdminUser;
ALTER ROLE Doctor                ADD MEMBER DrAdeyemi;
ALTER ROLE Nurse                 ADD MEMBER NurseAmaka;
ALTER ROLE BillingOfficer        ADD MEMBER BillingOfficer1;
ALTER ROLE Receptionist          ADD MEMBER ReceptionistA;
ALTER ROLE DataAnalyst           ADD MEMBER AnalystMhykerl;
ALTER ROLE ITAdministrator       ADD MEMBER ITAdmin;
GO

PRINT 'Users assigned to roles';
GO

-- =============================================
-- ROW LEVEL SECURITY
-- Doctors can only see their own
-- medical records and appointments
-- =============================================

-- Create security predicate function
CREATE FUNCTION dbo.fn_DoctorSecurityPredicate
    (@doctor_id INT)
RETURNS TABLE
WITH SCHEMABINDING
AS
RETURN
    SELECT 1 AS fn_result
    WHERE
        -- ITAdmin and DataAnalyst see everything
        IS_MEMBER('ITAdministrator') = 1
        OR IS_MEMBER('DataAnalyst') = 1
        OR IS_MEMBER('HospitalAdministrator') = 1
        -- Doctors only see their own records
        OR @doctor_id = (
            SELECT doctor_id
            FROM dbo.Doctors
            WHERE first_name + ' ' + last_name =
                  SUSER_SNAME()
        );
GO

-- Apply RLS to Appointments
CREATE SECURITY POLICY DoctorAppointmentPolicy
ADD FILTER PREDICATE dbo.fn_DoctorSecurityPredicate(doctor_id)
ON dbo.Appointments
WITH (STATE = ON);
GO

-- Apply RLS to MedicalRecords
CREATE SECURITY POLICY DoctorMedicalRecordPolicy
ADD FILTER PREDICATE dbo.fn_DoctorSecurityPredicate(doctor_id)
ON dbo.MedicalRecords
WITH (STATE = ON);
GO

PRINT 'Row Level Security applied';
GO

-- =============================================
-- SENSITIVE COLUMN PROTECTION
-- Mask sensitive patient data for
-- lower-privilege users
-- =============================================

-- Mask patient phone number for Receptionists
ALTER TABLE Patients
ALTER COLUMN phone_number
ADD MASKED WITH (FUNCTION = 'partial(0, "XXXXXXX", 4)');
GO

-- Mask patient email for Nurses
ALTER TABLE Patients
ALTER COLUMN email
ADD MASKED WITH (FUNCTION = 'email()');
GO

-- Mask patient national ID for non-admin users
ALTER TABLE Patients
ALTER COLUMN national_id
ADD MASKED WITH (FUNCTION = 'partial(0, "XXXXXXXX", 3)');
GO

-- Grant unmask permission to admin only
GRANT UNMASK TO AdminUser;
GRANT UNMASK TO ITAdmin;
GO

PRINT 'Dynamic data masking applied';
GO

-- =============================================
-- AUDIT LOGGING
-- Track who accessed sensitive data
-- =============================================

-- Create audit log table
CREATE TABLE [dbo].[AuditLog] (
    [audit_id]      INT             IDENTITY(1,1)   NOT NULL,
    [table_name]    NVARCHAR(100)   NOT NULL,
    [action]        NVARCHAR(10)    NOT NULL,
    [performed_by]  NVARCHAR(100)   NOT NULL DEFAULT SUSER_SNAME(),
    [performed_at]  DATETIME        NOT NULL DEFAULT GETDATE(),
    [old_value]     NVARCHAR(MAX)   NULL,
    [new_value]     NVARCHAR(MAX)   NULL,
    CONSTRAINT [PK_AuditLog] PRIMARY KEY CLUSTERED ([audit_id] ASC)
);
GO

-- Trigger: Log all updates to Billing
CREATE TRIGGER trg_Billing_Audit
ON Billing
AFTER UPDATE
AS
BEGIN
    INSERT INTO AuditLog (table_name, action, old_value, new_value)
    SELECT
        'Billing',
        'UPDATE',
        'payment_status: ' + d.payment_status +
        ' | amount_paid: ' + CAST(d.amount_paid AS VARCHAR),
        'payment_status: ' + i.payment_status +
        ' | amount_paid: ' + CAST(i.amount_paid AS VARCHAR)
    FROM deleted d
    JOIN inserted i ON d.billing_id = i.billing_id;
END;
GO

-- Trigger: Log all updates to MedicalRecords
CREATE TRIGGER trg_MedicalRecords_Audit
ON MedicalRecords
AFTER UPDATE
AS
BEGIN
    INSERT INTO AuditLog (table_name, action, old_value, new_value)
    SELECT
        'MedicalRecords',
        'UPDATE',
        'diagnosis: ' + d.diagnosis_description +
        ' | follow_up: ' + CAST(d.follow_up_required AS VARCHAR),
        'diagnosis: ' + i.diagnosis_description +
        ' | follow_up: ' + CAST(i.follow_up_required AS VARCHAR)
    FROM deleted d
    JOIN inserted i ON d.record_id = i.record_id;
END;
GO

-- Trigger: Log all deletes on Patients
CREATE TRIGGER trg_Patients_Delete_Audit
ON Patients
AFTER DELETE
AS
BEGIN
    INSERT INTO AuditLog (table_name, action, old_value)
    SELECT
        'Patients',
        'DELETE',
        'patient_id: ' + CAST(patient_id AS VARCHAR) +
        ' | name: ' + first_name + ' ' + last_name +
        ' | national_id: ' + national_id
    FROM deleted;
END;
GO

PRINT 'Audit logging configured';
GO

-- =============================================
-- Verifying security setup
-- =============================================

-- List all roles
SELECT
    name AS RoleName,
    type_desc AS RoleType
FROM sys.database_principals
WHERE type = 'R'
AND is_fixed_role = 0
AND name NOT IN ('public')
ORDER BY name;

-- List all users and their roles
SELECT
    dp.name AS UserName,
    dr.name AS RoleName
FROM sys.database_role_members drm
JOIN sys.database_principals dp ON drm.member_principal_id = dp.principal_id
JOIN sys.database_principals dr ON drm.role_principal_id = dr.principal_id
WHERE dp.type = 'S'
ORDER BY RoleName, UserName;

-- List all permissions per role
SELECT
    pr.name AS RoleName,
    pe.state_desc AS PermissionState,
    pe.permission_name AS Permission,
    ob.name AS TableName
FROM sys.database_permissions pe
JOIN sys.database_principals pr ON pe.grantee_principal_id = pr.principal_id
JOIN sys.objects ob ON pe.major_id = ob.object_id
WHERE pr.type = 'R'
AND pr.is_fixed_role = 0
ORDER BY RoleName, TableName, Permission;

PRINT 'Security verification done';
GO