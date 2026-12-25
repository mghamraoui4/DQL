-- Exercice SQL (DQL) - Customer / Product / Orders
-- Dialecte : MySQL 8 / MariaDB

-- 1. Toutes les données des clients
SELECT * FROM Customer;

-- 2. Produits dont le prix est entre 5000 et 10000 (bornes incluses)
SELECT product_name, category
FROM Product
WHERE Price BETWEEN 5000 AND 10000;

-- 3. Produits triés par prix décroissant
SELECT *
FROM Product
ORDER BY Price DESC;

-- 4a. Nombre de commandes, montant moyen, maximum et minimum
SELECT COUNT(*)          AS total_orders,
       AVG(total_amount) AS average_amount,
       MAX(total_amount) AS highest_amount,
       MIN(total_amount) AS lowest_amount
FROM Orders;

-- 4b. Nombre de commandes par produit
SELECT Product_id, COUNT(*) AS nb_orders
FROM Orders
GROUP BY Product_id;

-- 5. Clients ayant plus de 2 commandes
SELECT Customer_id
FROM Orders
GROUP BY Customer_id
HAVING COUNT(*) > 2;

-- 6. Nombre de commandes par mois en 2020
SELECT MONTH(OrderDate) AS order_month, COUNT(*) AS nb_orders
FROM Orders
WHERE OrderDate >= '2020-01-01' AND OrderDate < '2021-01-01'
GROUP BY MONTH(OrderDate)
ORDER BY order_month;

-- 7. Produit, client et date de chaque commande
SELECT p.product_name, c.customer_Name, o.OrderDate
FROM Orders o
JOIN Customer c ON c.Customer_id = o.Customer_id
JOIN Product p  ON p.Product_id  = o.Product_id;

-- 8. Commandes passées il y a trois mois (mois calendaire M-3)
SELECT *
FROM Orders
WHERE OrderDate >= DATE_FORMAT(CURDATE() - INTERVAL 3 MONTH, '%Y-%m-01')
  AND OrderDate <  DATE_FORMAT(CURDATE() - INTERVAL 2 MONTH, '%Y-%m-01');

-- 9. Clients n'ayant jamais commandé
SELECT c.Customer_id
FROM Customer c
WHERE NOT EXISTS (
    SELECT 1
    FROM Orders o
    WHERE o.Customer_id = c.Customer_id
);
