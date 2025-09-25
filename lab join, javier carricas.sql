USE  w3schools;

-- 1. Obtener el nombre del cliente y la fecha de sus pedidos.
SELECT c.customer_name, o.order_date
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;

-- 2. Mostrar todos los clientes y, si tienen, los pedidos asociados.
SELECT c.customer_name, o.order_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- 3. Mostrar todas las órdenes y los clientes, si es que tienen.
SELECT o.order_id, c.customer_name
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id;

-- 4. Obtener el número total de pedidos por cada cliente.
SELECT c.customer_name, COUNT(o.order_id) as total_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name;

-- 5. Mostrar clientes que tienen más de 5 pedidos.
SELECT c.customer_name, COUNT(o.order_id) as total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 5;

-- 6. Mostrar el total de pedidos por cliente para pedidos con estado 'Shipped'.
SELECT c.customer_name, COUNT(o.order_id) as total_shipped_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Shipped'
GROUP BY c.customer_name;

-- 7. Mostrar clientes con más de 3 pedidos que están en estado 'Pending'.
SELECT c.customer_name, COUNT(o.order_id) as pending_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Pending'
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 3;

-- 8. Mostrar los clientes que han realizado pedidos en 2024.
SELECT DISTINCT c.customer_name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE YEAR(o.order_date) = 2024;

-- 9. Mostrar las órdenes de los clientes que viven en ciudades específicas (ejemplo 'Madrid').
SELECT o.order_id, c.customer_name, c.city
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.city = 'Madrid';

-- 10. Mostrar los clientes cuyos nombres comienzan con 'J'.
SELECT customer_name
FROM customers
WHERE customer_name LIKE 'J%';

-- 11. Mostrar las órdenes realizadas entre el 1 de febrero de 2024 y el 30 de abril de 2024.
SELECT order_id, order_date
FROM orders
WHERE order_date BETWEEN '2024-02-01' AND '2024-04-30';

-- 12. Mostrar las órdenes con estado 'Pending' o 'Cancelled'.
SELECT order_id, status
FROM orders
WHERE status IN ('Pending', 'Cancelled');

-- 13. Mostrar los pedidos realizados por clientes de 'Madrid' con estado 'Shipped'.
SELECT o.order_id, c.customer_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.city = 'Madrid' AND o.status = 'Shipped';

-- 14. Mostrar todos los clientes y sus pedidos, incluyendo aquellos que no tienen pedidos en 2024.
SELECT c.customer_name, o.order_id, o.order_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id AND YEAR(o.order_date) = 2024;

-- 15. Mostrar los clientes que tienen más de 3 pedidos.
SELECT c.customer_name, COUNT(o.order_id) as total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 3;

-- 16. Mostrar los clientes que tienen más de 5 pedidos en estado 'Shipped'.
SELECT c.customer_name, COUNT(o.order_id) as shipped_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Shipped'
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 5;

-- 17. Mostrar el número de pedidos por cliente y estado.
SELECT c.customer_name, o.status, COUNT(o.order_id) as total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name, o.status;

-- 18. Mostrar el nombre del cliente y un mensaje dependiendo del estado de sus pedidos.
SELECT c.customer_name,
CASE
  WHEN o.status = 'Shipped' THEN 'Pedido enviado'
  WHEN o.status = 'Pending' THEN 'Pedido pendiente'
  WHEN o.status = 'Cancelled' THEN 'Pedido cancelado'
  ELSE 'Estado desconocido'
END AS mensaje_estado
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;
