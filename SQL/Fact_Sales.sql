
SELECT
    i.order_id,
    i.order_item_id,
    o.customer_id,
    i.product_id,
    i.seller_id,
    CAST(o.order_purchase_timestamp AS DATE) AS date_key,
    i.price,
    i.freight_value
INTO dbo.Fact_Sales
FROM dbo.Raw_Items AS i
INNER JOIN dbo.Raw_Orders AS o
    ON i.order_id = o.order_id;
GO

-- Primary Key
ALTER TABLE dbo.Fact_Sales
ADD CONSTRAINT PK_Fact_Sales
PRIMARY KEY (order_id, order_item_id);
GO

-- Foreign Keys
ALTER TABLE dbo.Fact_Sales
ADD CONSTRAINT FK_Fact_Sales_Customer
FOREIGN KEY (customer_id)
REFERENCES dbo.Dim_Customer(customer_id);

ALTER TABLE dbo.Fact_Sales
ADD CONSTRAINT FK_Fact_Sales_Product
FOREIGN KEY (product_id)
REFERENCES dbo.Dim_Product(product_id);

ALTER TABLE dbo.Fact_Sales
ADD CONSTRAINT FK_Fact_Sales_Seller
FOREIGN KEY (seller_id)
REFERENCES dbo.Dim_Seller(seller_id);

ALTER TABLE dbo.Fact_Sales
ADD CONSTRAINT FK_Fact_Sales_Date
FOREIGN KEY (date_key)
REFERENCES dbo.Dim_Date(date_key);
GO
