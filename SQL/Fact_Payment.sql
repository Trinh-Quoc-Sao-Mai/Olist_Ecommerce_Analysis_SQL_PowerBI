
SELECT
    p.order_id,
    p.payment_sequential,
    o.customer_id,
    CAST(o.order_purchase_timestamp AS DATE) AS date_key,
    p.payment_type,
    p.payment_installments,
    p.payment_value
INTO dbo.Fact_Payment
FROM dbo.Raw_Payments AS p
INNER JOIN dbo.Raw_Orders AS o
    ON p.order_id = o.order_id;
GO

-- Primary Key
ALTER TABLE dbo.Fact_Payment
ADD CONSTRAINT PK_Fact_Payment
PRIMARY KEY (order_id, payment_sequential);
GO

-- Foreign Keys
ALTER TABLE dbo.Fact_Payment
ADD CONSTRAINT FK_Fact_Payment_Customer
FOREIGN KEY (customer_id)
REFERENCES dbo.Dim_Customer(customer_id);


ALTER TABLE dbo.Fact_Payment
ADD CONSTRAINT FK_Fact_Payment_Date
FOREIGN KEY (date_key)
REFERENCES dbo.Dim_Date(date_key);