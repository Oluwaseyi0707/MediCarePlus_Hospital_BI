USE MediCarePlus_DW;
GO

INSERT INTO [dbo].[DimDepartments] (
    department_id, department_name,
    location, phone_number, head_of_dept
)
SELECT
    department_id,
    department_name,
    location,
    phone_number,
    head_of_dept
FROM [MediCarePlus].[dbo].[Departments];
GO

PRINT 'DimDepartments loaded with ' +
      CAST((SELECT COUNT(*) FROM DimDepartments) AS VARCHAR) + ' rows';
GO