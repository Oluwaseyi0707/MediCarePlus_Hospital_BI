CREATE TRIGGER trg_UpdatePaymentStatus
ON Billing
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE b
    SET payment_status =
        CASE
            WHEN b.amount_paid = 0 THEN 'Pending'
            WHEN b.amount_paid < b.total_amount THEN 'Partially Paid'
            WHEN b.amount_paid >= b.total_amount THEN 'Paid'
        END
    FROM Billing b
    INNER JOIN inserted i
        ON b.billing_id = i.billing_id;
END;
GO





--Test 1

SELECT TOP 1 *
FROM Billing;

--Updating
UPDATE Billing
SET amount_paid = 0
WHERE billing_id = 1;


--Lets check if the payment status will change
SELECT billing_id,
       total_amount,
       amount_paid,
       payment_status
FROM Billing
WHERE billing_id = 1;

--Result = Pending

--Test 2
UPDATE Billing
SET amount_paid = total_amount / 2
WHERE billing_id = 1;

--Checking the payment status again
SELECT billing_id,
       total_amount,
       amount_paid,
       payment_status
FROM Billing
WHERE billing_id = 1;

--Result = Partially Paid


--Test 3
UPDATE Billing
SET amount_paid = total_amount
WHERE billing_id = 1;

--Checking the payment status again
SELECT billing_id,
       total_amount,
       amount_paid,
       payment_status
FROM Billing
WHERE billing_id = 1;

--Result = Paid