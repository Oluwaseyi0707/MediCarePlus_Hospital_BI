-- Revenue by Payment Status
SELECT
    payment_status,
    SUM(total_amount) AS TotalRevenue
FROM Billing
GROUP BY payment_status
ORDER BY TotalRevenue DESC;