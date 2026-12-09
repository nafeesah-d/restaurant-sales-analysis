USE RestaurantDB;
GO

INSERT INTO dbo.order_details (
    order_details_id,
    order_id,
    order_date,
    order_time,
    item_id
)
SELECT
    order_details_id,
    order_id,
    order_date,
    order_time,
    TRY_CONVERT(
        SMALLINT,
        NULLIF(
            REPLACE(LTRIM(RTRIM(item_id)), CHAR(13), ''),
            'NULL'
        )
    )
FROM dbo.order_details_staging;
GO