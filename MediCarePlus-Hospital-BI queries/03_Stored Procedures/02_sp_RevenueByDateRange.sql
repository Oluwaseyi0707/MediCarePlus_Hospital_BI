CREATE PROCEDURE sp_RevenueByDateRange
    @StartDate DATE,
    @EndDate DATE
AS
BEGIN
    SELECT
        COUNT(*) AS TotalBills,
        SUM(total_amount) AS TotalRevenue,
        SUM(amount_paid) AS AmountCollected,
        SUM(total_amount - amount_paid) AS OutstandingBalance
    FROM Billing
    WHERE billing_date BETWEEN @StartDate AND @EndDate;
END;
GO




EXEC sp_RevenueByDateRange
    @StartDate = '2024-01-01',
    @EndDate = '2025-12-31';