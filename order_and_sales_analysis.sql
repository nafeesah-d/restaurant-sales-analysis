-- combine menu_items and order_details
SELECT *
FROM menu_items
INNER JOIN order_details
ON menu_items.menu_item_id = order_details.item_id

--most ordered item and its category
SELECT TOP 1 m.item_name,m.category, COUNT(*) as times_ordered
FROM menu_items as m
INNER JOIN order_details as o
ON m.menu_item_id = o.item_id
GROUP BY m.item_name, m.category
ORDER BY COUNT(*) DESC

--least ordered item and its category
SELECT TOP 1 m.item_name, m.category, COUNT(*) as times_ordered
FROM menu_items as m
INNER JOIN order_details as o
ON m.menu_item_id = o.item_id
GROUP BY m.item_name, m.category
ORDER BY COUNT(*) ASC

--view the details of the highest spend order. what insights can you gather from the results
SELECT TOP 1 o.order_id, SUM(m.price) as total_amount_spent
FROM order_details as o
INNER JOIN menu_items as m
ON o.item_id = m.menu_item_id
GROUP BY o.order_id
ORDER BY SUM(m.price) DESC

SELECT *
FROM order_details as o
INNER JOIN menu_items as m
ON o.item_id = m.menu_item_id
WHERE o.order_id = 440

/*
INSIGHT – HIGHEST SPENDING ORDER:
Order 440 was the highest-spending order, with a total value of $192.15.
The order contained 14 items and was placed on January 8, 2023, at 12:16 PM.
Italian dishes were the most represented category, accounting for 8 of the 14 items. The order also included Mexican, American and Asian dishes.
Several items were priced at $17.95, contributing significantly to the overall order value.
This suggests that the high order value was driven by both the number of items purchased and the inclusion of higher-priced dishes.
*/

--view the details of the top 5 highest spend orders. what insights can you gather from the results
SELECT TOP 5 o.order_id, SUM(m.price) as total_amount_spent
FROM order_details as o
INNER JOIN menu_items as m
ON o.item_id = m.menu_item_id
GROUP BY o.order_id
ORDER BY SUM(m.price) DESC

SELECT *
FROM dbo.order_details AS o
INNER JOIN dbo.menu_items AS m
    ON o.item_id = m.menu_item_id
WHERE o.order_id IN (
    SELECT TOP 5
        o.order_id
    FROM dbo.order_details AS o
    INNER JOIN dbo.menu_items AS m
        ON o.item_id = m.menu_item_id
    GROUP BY o.order_id
    ORDER BY SUM(m.price) DESC
)
ORDER BY o.order_id;

/*
TOP 5 HIGHEST-SPENDING ORDERS - KEY FINDINGS

1. Order 440 was the highest-spending order, generating $192.15.

2. All five orders contained between 13 and 14 items,
   suggesting that order quantity contributes to high spending.

3. Italian dishes appeared frequently across the five orders.

4. Some customers ordered multiple portions of the same dish.

5. The orders contained a variety of cuisines, including
   Italian, Asian, Mexican and American.

NOTE:
These findings describe only the five highest-spending orders
and should not be treated as trends across all customers.
*/