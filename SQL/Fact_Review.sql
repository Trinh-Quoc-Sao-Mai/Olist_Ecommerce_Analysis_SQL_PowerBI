
SELECT
    IDENTITY(INT, 1, 1) AS review_key,
    r.review_id,
    r.order_id,
    o.customer_id,
    r.review_score,
    r.review_comment_title,
    r.review_comment_message,
    r.review_creation_date,
    r.review_answer_timestamp
INTO dbo.Fact_Review
FROM dbo.Raw_Reviews AS r
INNER JOIN dbo.Raw_Orders AS o
    ON r.order_id = o.order_id;
GO

-- Primary Key
ALTER TABLE dbo.Fact_Review
ADD CONSTRAINT PK_Fact_Review
PRIMARY KEY (review_key);
GO

-- Foreign Key
ALTER TABLE dbo.Fact_Review
ADD CONSTRAINT FK_Fact_Review_Customer
FOREIGN KEY (customer_id)
REFERENCES dbo.Dim_Customer(customer_id);
GO
