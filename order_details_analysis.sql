--view order_details table
SELECT *
FROM order_details

--date range of the table
SELECT MIN(order_date) as earliest_order_date, MAX(order_date) as latest_order_date
FROM order_details

--number of orders within date range, number of items ordered
SELECT COUNT(DISTINCT order_id) as num_of_orders, COUNT(*) as num_of_items_ordered
FROM order_details

--order with most number of items
SELECT TOP 1 order_id, COUNT(*) as num_of_items
FROM order_details
GROUP BY order_id
ORDER BY COUNT(*) DESC

--orders with more than 12 items
SELECT COUNT(*) as orders_over_12_items
FROM (
SELECT order_id
FROM order_details
GROUP BY order_id
HAVING COUNT(*) > 12
) AS orders