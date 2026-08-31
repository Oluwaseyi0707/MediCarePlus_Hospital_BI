-- Running Total Revenue by Month
SELECT
    YEAR(billing_date) AS BillingYear,
    MONTH(billing_date) AS BillingMonth,
    FORMAT(DATEFROMPARTS(YEAR(billing_date), MONTH(billing_date), 1), 'MMM yyyy') AS MonthName,
    SUM(total_amount) AS MonthlyRevenue,
    SUM(SUM(total_amount)) OVER (
        PARTITION BY YEAR(billing_date)
        ORDER BY MONTH(billing_date)
    ) AS RunningTotalRevenue,
    SUM(SUM(amount_paid)) OVER (
        PARTITION BY YEAR(billing_date)
        ORDER BY MONTH(billing_date)
    ) AS RunningTotalCollected
FROM Billing
GROUP BY YEAR(billing_date), MONTH(billing_date)
ORDER BY BillingYear, BillingMonth;