CREATE FUNCTION fn_OutstandingBalance
(
    @TotalAmount DECIMAL(10,2),
    @AmountPaid DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN (@TotalAmount - @AmountPaid);
END;
GO




SELECT
    billing_id,
    total_amount,
    amount_paid,
    dbo.fn_OutstandingBalance(total_amount, amount_paid) AS OutstandingBalance
FROM Billing;