-- Outstanding Balance Aging Analysis
SELECT
    payment_status,
    COUNT(*) AS TotalBills,
    SUM(total_amount - amount_paid) AS TotalOutstanding,
    SUM(CASE
        WHEN DATEDIFF(DAY, billing_date, GETDATE()) <= 30
        THEN total_amount - amount_paid ELSE 0
    END) AS Within30Days,
    SUM(CASE
        WHEN DATEDIFF(DAY, billing_date, GETDATE()) BETWEEN 31 AND 60
        THEN total_amount - amount_paid ELSE 0
    END) AS Between31And60Days,
    SUM(CASE
        WHEN DATEDIFF(DAY, billing_date, GETDATE()) BETWEEN 61 AND 90
        THEN total_amount - amount_paid ELSE 0
    END) AS Between61And90Days,
    SUM(CASE
        WHEN DATEDIFF(DAY, billing_date, GETDATE()) > 90
        THEN total_amount - amount_paid ELSE 0
    END) AS Over90Days
FROM Billing
WHERE payment_status IN ('Pending', 'Overdue')
GROUP BY payment_status
ORDER BY TotalOutstanding DESC;