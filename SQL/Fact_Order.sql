
SELECT
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date
INTO dbo.Fact_Orders
FROM dbo.Raw_Orders;


ALTER TABLE dbo.Fact_Orders
ADD CONSTRAINT PK_Fact_Orders
PRIMARY KEY (order_id);



ALTER TABLE dbo.Fact_Orders
ADD CONSTRAINT FK_Fact_Orders_Dim_Customer
FOREIGN KEY (customer_id)
REFERENCES dbo.Dim_Customer(customer_id);

ALTER TABLE dbo.Fact_Orders
ADD CONSTRAINT FK_Fact_Orders_Dim_Date
FOREIGN KEY (date_key)
REFERENCES dbo.Dim_Customer(date_key);