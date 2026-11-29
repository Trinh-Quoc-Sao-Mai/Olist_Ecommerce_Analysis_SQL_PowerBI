SELECT
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state
INTO dbo.Dim_Seller
FROM dbo.Raw_Sellers;