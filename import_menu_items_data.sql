
USE RestaurantDB;
GO

BULK INSERT dbo.menu_items
FROM 'C:\Users\hp\OneDrive\Desktop\DA datasets\Restaurant Orders\menu_items.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);
GO
