-- Year-on-Year Revenue Comparison using LAG
WITH YearlyRevenue AS (
    SELECT
        YEAR(billing_date) AS BillingYear,
        SUM(total_amount) AS TotalRevenue,
        SUM(amount_paid) AS TotalCollected,
        SUM(total_amount - amount_paid) AS OutstandingBalance,
        COUNT(*) AS TotalBills
    FROM Billing
    GROUP BY YEAR(billing_date)
)
SELECT
    BillingYear,
    TotalRevenue,
    TotalCollected,
    OutstandingBalance,
    TotalBills,
    LAG(TotalRevenue) OVER (ORDER BY BillingYear) AS PreviousYearRevenue,
    TotalRevenue - LAG(TotalRevenue) OVER (ORDER BY BillingYear) AS YoYChange,
    FORMAT(
        CAST(TotalRevenue - LAG(TotalRevenue) OVER (ORDER BY BillingYear) AS FLOAT)
        / NULLIF(LAG(TotalRevenue) OVER (ORDER BY BillingYear), 0),
        'P2'
    ) AS YoYChangePercent
FROM YearlyRevenue
ORDER BY BillingYear;