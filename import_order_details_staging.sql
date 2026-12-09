USE RestaurantDB;
GO

BULK INSERT dbo.order_details_staging
FROM 'C:\Users\hp\OneDrive\Desktop\DA datasets\Restaurant Orders\order_details.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);
GO