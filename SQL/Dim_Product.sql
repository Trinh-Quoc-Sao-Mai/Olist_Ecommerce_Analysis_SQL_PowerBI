EXEC sp_rename
    'dbo.Raw_Category_Translation.Column1',
    'product_category_name',
    'COLUMN';

EXEC sp_rename
    'dbo.Raw_Category_Translation.Column2',
    'product_category_name_english',
    'COLUMN';


SELECT
    p.product_id,
    p.product_category_name,
    t.product_category_name_english,
    p.product_name_lenght,
    p.product_description_lenght,
    p.product_photos_qty,
    p.product_weight_g,
    p.product_length_cm,
    p.product_height_cm,
    p.product_width_cm
INTO dbo.Dim_Product
FROM dbo.Raw_Products AS p
LEFT JOIN dbo.Raw_Category_Translation AS t
    ON p.product_category_name = t.product_category_name;