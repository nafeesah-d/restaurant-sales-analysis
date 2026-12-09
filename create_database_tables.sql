USE RestaurantDB;
GO

CREATE TABLE dbo.order_details (
    order_details_id SMALLINT NOT NULL PRIMARY KEY,
    order_id SMALLINT NOT NULL,
    order_date DATE,
    order_time TIME,
    item_id SMALLINT
);

CREATE TABLE dbo.menu_items (
    menu_item_id SMALLINT NOT NULL PRIMARY KEY,
    item_name VARCHAR(45),
    category VARCHAR(45),
    price DECIMAL(5,2)
);
GO
