SELECT
    CAST(calendar_date AS DATE) AS date_key,
    YEAR(calendar_date) AS year,
    MONTH(calendar_date) AS month,
    DATENAME(MONTH, calendar_date) AS month_name,
    DATEPART(QUARTER, calendar_date) AS quarter,
    DAY(calendar_date) AS day_of_month
INTO dbo.Dim_Date
FROM (
    SELECT DISTINCT
        CAST(order_purchase_timestamp AS DATE) AS calendar_date
    FROM dbo.Raw_Orders
    WHERE order_purchase_timestamp IS NOT NULL
) AS dates;

ALTER TABLE dbo.Dim_Date
ALTER COLUMN date_key DATE NOT NULL;

ALTER TABLE dbo.Dim_Date
ADD CONSTRAINT PK_Dim_Date
PRIMARY KEY (date_key);