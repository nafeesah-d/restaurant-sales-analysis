USE RestaurantDB;
GO

CREATE TABLE dbo.order_details_staging (
    order_details_id SMALLINT,
    order_id SMALLINT,
    order_date DATE,
    order_time TIME,
    item_id VARCHAR(10)
);
GO