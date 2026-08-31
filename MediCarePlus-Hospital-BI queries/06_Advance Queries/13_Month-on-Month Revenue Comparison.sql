-- Month-on-Month Revenue Comparison using LAG
WITH MonthlyRevenue AS (
    SELECT
        YEAR(billing_date) AS BillingYear,
        MONTH(billing_date) AS BillingMonth,
        FORMAT(DATEFROMPARTS(YEAR(billing_date), MONTH(billing_date), 1), 'MMM yyyy') AS MonthName,
        SUM(total_amount) AS TotalRevenue,
        SUM(amount_paid) AS TotalCollected
    FROM Billing
    GROUP BY YEAR(billing_date), MONTH(billing_date)
)
SELECT
    BillingYear,
    BillingMonth,
    MonthName,
    TotalRevenue,
    TotalCollected,
    LAG(TotalRevenue) OVER (ORDER BY BillingYear, BillingMonth) AS PreviousMonthRevenue,
    TotalRevenue - LAG(TotalRevenue) OVER (ORDER BY BillingYear, BillingMonth) AS MoMChange,
    FORMAT(
        CAST(TotalRevenue - LAG(TotalRevenue) OVER (ORDER BY BillingYear, BillingMonth) AS FLOAT)
        / NULLIF(LAG(TotalRevenue) OVER (ORDER BY BillingYear, BillingMonth), 0),
        'P2'
    ) AS MoMChangePercent
FROM MonthlyRevenue
ORDER BY BillingYear, BillingMonth;