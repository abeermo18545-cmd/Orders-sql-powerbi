CREATE  VIEW all_orders as 
SELECT ï»¿OrderID,ProductID,CustomerID,OrderDate,Sales,'archive'as source FROM archive_orders
UNION ALL
SELECT ï»¿OrderID,ProductID,CustomerID,OrderDate,Sales,'current'as source FROM orders;

SELECT * FROM all_orders;

SELECT *,
    CASE
        WHEN Sales >= 50 THEN 'High Value'
        WHEN Sales >= 25 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS SalesCategory
FROM all_orders;

SELECT AVG(Sales)
FROM all_orders;

SELECT *
FROM all_orders
WHERE Sales > (
    SELECT AVG(Sales)
    FROM all_orders
);

SELECT CustomerID FROM orders
UNION
SELECT CustomerID FROM archive_orders;


