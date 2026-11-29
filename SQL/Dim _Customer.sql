SELECT
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
INTO dbo.Dim_Customer
FROM dbo.Raw_Customers;