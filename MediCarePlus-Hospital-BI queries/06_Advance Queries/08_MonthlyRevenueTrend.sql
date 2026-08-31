-- Monthly Revenue Trend
SELECT
    YEAR(billing_date) AS BillingYear,
    MONTH(billing_date) AS BillingMonth,
    SUM(total_amount) AS TotalRevenue
FROM Billing
GROUP BY
    YEAR(billing_date),
    MONTH(billing_date)
ORDER BY
    BillingYear,
    BillingMonth;