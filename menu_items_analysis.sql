--view menu_items table
SELECT *
FROM menu_items

--number of items on menu
SELECT COUNT(*) AS total_menu_items
FROM menu_items

--least and most expensive items on menu
SELECT item_name, price
FROM menu_items
WHERE price = ( SELECT MAX(price) from menu_items) 
OR price = (SELECT MIN(price) from menu_items);

--no of italian dishes
SELECT COUNT(*) AS no_of_italian
FROM menu_items
WHERE category = 'Italian'

--least and most expensive italian dishes
SELECT item_name,price
FROM menu_items
WHERE category = 'Italian'
AND  (price = (SELECT MAX(price)
from menu_items
WHERE category= 'Italian') OR
price = (SELECT MIN(price)
from menu_items
WHERE category = 'Italian'));

--no of dishes in each category and average dish price per category
SELECT category, COUNT(*) as dishes_per_category, ROUND(AVG(price),2) as avg_dish_price
from menu_items
GROUP BY category