USE Ecommerce_Product_DB;

SELECT COUNT(*) AS total_completed_orders FROM Orders WHERE order_status = 'Delivered';

SELECT COALESCE(SUM(total_amount), 0) AS total_sales_revenue FROM Orders WHERE order_status = 'Delivered';

SELECT ROUND(AVG(total_amount), 2) AS average_order_value FROM Orders WHERE order_status = 'Delivered';

SELECT MIN(total_amount) AS lowest_order_amount,
       MAX(total_amount) AS highest_order_amount
FROM Orders WHERE order_status = 'Delivered';

SELECT order_status, COUNT(*) AS order_count FROM Orders GROUP BY order_status ORDER BY order_count DESC;

SELECT c.c_id, c.c_name, SUM(o.total_amount) AS total_spending FROM Customer c JOIN Orders o ON o.c_id = c.c_id WHERE o.order_status = 'Delivered' GROUP BY c.c_id, c.c_name
HAVING SUM(o.total_amount) > 5000 ORDER BY total_spending DESC;
SELECT order_id, order_date, total_amount FROM Orders WHERE order_status = 'Delivered' ORDER BY total_amount DESC LIMIT 5;

SELECT COUNT(*) AS total_orders FROM Orders WHERE order_status = 'Delivered';

SELECT COALESCE(SUM(total_amount), 0) AS total_revenue FROM Orders WHERE order_status = 'Delivered';

SELECT ROUND(AVG(total_amount), 2) AS average_order_value FROM Orders WHERE order_status = 'Delivered';

SELECT MAX(total_amount) AS highest_order_amount,
       MIN(total_amount) AS lowest_order_amount
FROM Orders WHERE order_status = 'Delivered';

SELECT COALESCE(SUM(total_amount), 0) AS period_sales FROM Orders WHERE order_status = 'Delivered' AND order_date >= '2026-01-01' AND order_date <  '2027-01-01';

SELECT c.c_id, c.c_name, COUNT(o.order_id) AS number_of_orders FROM Customer c LEFT JOIN Orders o ON o.c_id = c.c_id AND o.order_status = 'Delivered' GROUP BY c.c_id, c.c_name
ORDER BY number_of_orders DESC, c.c_name;

SELECT c.c_id, c.c_name,
       COALESCE(SUM(o.total_amount), 0) AS total_spending FROM Customer c LEFT JOIN Orders o ON o.c_id = c.c_id
AND o.order_status = 'Delivered' GROUP BY c.c_id, c.c_name ORDER BY total_spending DESC;

SELECT c.c_id, c.c_name,ROUND(AVG(o.total_amount), 2) AS average_spending_per_order FROM Customer c JOIN Orders o ON o.c_id = c.c_id WHERE o.order_status = 'Delivered'
GROUP BY c.c_id, c.c_name ORDER BY average_spending_per_order DESC;

WITH customer_totals AS (
    SELECT c.c_id, c.c_name, SUM(o.total_amount) AS total_spending
    FROM Customer c
    JOIN Orders o ON o.c_id = c.c_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.c_id, c.c_name
)
SELECT c_id, c_name, total_spending
FROM customer_totals
WHERE total_spending = (SELECT MAX(total_spending) FROM customer_totals);

SELECT c.c_id, c.c_name, COUNT(o.order_id) AS number_of_orders
FROM Customer c
LEFT JOIN Orders o
  ON o.c_id = c.c_id
 AND o.order_status = 'Delivered'
GROUP BY c.c_id, c.c_name
HAVING COUNT(o.order_id) <= 1
ORDER BY number_of_orders, c.c_name;

SELECT c.c_id, c.c_name, SUM(o.total_amount) AS total_spending FROM Customer c JOIN Orders o ON o.c_id = c.c_id WHERE o.order_status = 'Delivered'
GROUP BY c.c_id, c.c_name ORDER BY total_spending DESC LIMIT 5;

WITH customer_counts AS (
    SELECT c.c_id, c.c_name, COUNT(o.order_id) AS order_count
    FROM Customer c
    JOIN Orders o ON o.c_id = c.c_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.c_id, c.c_name
)
SELECT c_id, c_name, order_count FROM customer_counts WHERE order_count = (SELECT MAX(order_count) FROM customer_counts);

SELECT c.c_id, c.c_name, COUNT(o.order_id) AS order_count FROM Customer c JOIN Orders o ON o.c_id = c.c_id WHERE o.order_status = 'Delivered'
GROUP BY c.c_id, c.c_name HAVING COUNT(o.order_id) >= 3 ORDER BY order_count DESC;

SELECT c.c_id, c.c_name, SUM(o.total_amount) AS total_spending FROM Customer c JOIN Orders o ON o.c_id = c.c_id WHERE o.order_status = 'Delivered'
GROUP BY c.c_id, c.c_name HAVING SUM(o.total_amount) >= 10000 ORDER BY total_spending DESC;

SELECT p.Product_ID, p.Product_Name,
       SUM(od.quantity) AS quantity_sold
FROM Product p JOIN Order_Details od ON od.product_id = p.Product_ID JOIN Orders o ON o.order_id = od.order_id WHERE o.order_status = 'Delivered'
GROUP BY p.Product_ID, p.Product_Name ORDER BY quantity_sold DESC LIMIT 5;

SELECT p.Product_ID, p.Product_Name,
       SUM(od.quantity * od.price) AS revenue_generated
FROM Product p JOIN Order_Details od ON od.product_id = p.Product_ID JOIN Orders o ON o.order_id = od.order_id WHERE o.order_status = 'Delivered'
GROUP BY p.Product_ID, p.Product_Name ORDER BY revenue_generated DESC LIMIT 5;

SELECT p.Product_ID, p.Product_Name,
       COALESCE(SUM(CASE WHEN o.order_status = 'Delivered'
                         THEN od.quantity ELSE 0 END), 0) AS quantity_sold
FROM Product p
LEFT JOIN Order_Details od ON od.product_id = p.Product_ID
LEFT JOIN Orders o ON o.order_id = od.order_id
GROUP BY p.Product_ID, p.Product_Name
ORDER BY quantity_sold ASC, p.Product_Name
LIMIT 5;

SELECT p.Product_ID, p.Product_Name,
       COALESCE(SUM(CASE WHEN o.order_status = 'Delivered'
                         THEN od.quantity ELSE 0 END), 0) AS quantity_sold
FROM Product p
LEFT JOIN Order_Details od ON od.product_id = p.Product_ID
LEFT JOIN Orders o ON o.order_id = od.order_id
GROUP BY p.Product_ID, p.Product_Name
HAVING quantity_sold <= 2
ORDER BY quantity_sold ASC;

SELECT cat.Category_ID, cat.Category_Name,
       COALESCE(SUM(CASE WHEN o.order_status = 'Delivered'
                         THEN od.quantity * od.price ELSE 0 END), 0) AS total_revenue
FROM Category cat
LEFT JOIN Product p ON p.Category_ID = cat.Category_ID
LEFT JOIN Order_Details od ON od.product_id = p.Product_ID
LEFT JOIN Orders o ON o.order_id = od.order_id
GROUP BY cat.Category_ID, cat.Category_Name
ORDER BY total_revenue DESC;

SELECT cat.Category_ID, cat.Category_Name,
       COALESCE(SUM(CASE WHEN o.order_status = 'Delivered'
                         THEN od.quantity ELSE 0 END), 0) AS units_sold
FROM Category cat
LEFT JOIN Product p ON p.Category_ID = cat.Category_ID
LEFT JOIN Order_Details od ON od.product_id = p.Product_ID
LEFT JOIN Orders o ON o.order_id = od.order_id
GROUP BY cat.Category_ID, cat.Category_Name
ORDER BY units_sold DESC;

WITH category_sales AS (
    SELECT cat.Category_ID, cat.Category_Name,
           COALESCE(SUM(CASE WHEN o.order_status = 'Delivered'
                             THEN od.quantity * od.price ELSE 0 END), 0) AS total_revenue
    FROM Category cat
    LEFT JOIN Product p ON p.Category_ID = cat.Category_ID
    LEFT JOIN Order_Details od ON od.product_id = p.Product_ID
    LEFT JOIN Orders o ON o.order_id = od.order_id
    GROUP BY cat.Category_ID, cat.Category_Name
)
SELECT Category_ID, Category_Name, total_revenue
FROM category_sales
WHERE total_revenue = (SELECT MAX(total_revenue) FROM category_sales);

SELECT cat.Category_ID, cat.Category_Name,
       ROUND(
         SUM(CASE WHEN o.order_status = 'Delivered'
                  THEN od.quantity * od.price ELSE 0 END)
         / NULLIF(SUM(CASE WHEN o.order_status = 'Delivered'
                           THEN od.quantity ELSE 0 END), 0), 2
       ) AS average_sales_per_unit
FROM Category cat
LEFT JOIN Product p ON p.Category_ID = cat.Category_ID
LEFT JOIN Order_Details od ON od.product_id = p.Product_ID
LEFT JOIN Orders o ON o.order_id = od.order_id
GROUP BY cat.Category_ID, cat.Category_Name
ORDER BY average_sales_per_unit DESC;

SELECT COALESCE(SUM(total_amount), 0) AS total_sales_revenue,
       COUNT(*) AS number_of_orders,
       ROUND(AVG(total_amount), 2) AS average_order_value,
       MAX(total_amount) AS highest_order_value
FROM Orders
WHERE order_status = 'Delivered';

SELECT c.c_name AS customer_name,
       COUNT(o.order_id) AS number_of_orders,
       COALESCE(SUM(o.total_amount), 0) AS total_spending,
       CASE
         WHEN COUNT(o.order_id) >= 3 THEN 'Frequent'
         WHEN COUNT(o.order_id) BETWEEN 1 AND 2 THEN 'Occasional'
         ELSE 'No completed purchases'
       END AS purchase_frequency
FROM Customer c
LEFT JOIN Orders o
  ON o.c_id = c.c_id
 AND o.order_status = 'Delivered'
GROUP BY c.c_id, c.c_name
ORDER BY total_spending DESC;

SELECT p.Product_Name AS product_name,
       COALESCE(SUM(CASE WHEN o.order_status = 'Delivered'
                         THEN od.quantity ELSE 0 END), 0) AS quantity_sold,
       COALESCE(SUM(CASE WHEN o.order_status = 'Delivered'
                         THEN od.quantity * od.price ELSE 0 END), 0) AS revenue_generated
FROM Product p
LEFT JOIN Order_Details od ON od.product_id = p.Product_ID
LEFT JOIN Orders o ON o.order_id = od.order_id
GROUP BY p.Product_ID, p.Product_Name
ORDER BY revenue_generated DESC;

SELECT cat.Category_Name AS category_name,
       COALESCE(SUM(CASE WHEN o.order_status = 'Delivered'
                         THEN od.quantity ELSE 0 END), 0) AS total_product_units_sold,
       COALESCE(SUM(CASE WHEN o.order_status = 'Delivered'
                         THEN od.quantity * od.price ELSE 0 END), 0) AS total_revenue
FROM Category cat
LEFT JOIN Product p ON p.Category_ID = cat.Category_ID
LEFT JOIN Order_Details od ON od.product_id = p.Product_ID
LEFT JOIN Orders o ON o.order_id = od.order_id
GROUP BY cat.Category_ID, cat.Category_Name
ORDER BY total_revenue DESC;


