-- 1. Пары «сотрудник — клиент» из заказов с максимальным количеством единиц товара
SELECT company_name AS customer,
       CONCAT(first_name, ' ', last_name) AS employee
FROM skytask.orders
JOIN skytask.employees ON orders.employee_id = employees.employee_id
JOIN skytask.customers ON orders.customer_id = customers.customer_id
JOIN skytask.order_details ON orders.order_id = order_details.order_id
WHERE quantity = (SELECT MAX(quantity) FROM skytask.order_details);

-- 2. Товары с остатком меньше 25 и контакты их поставщиков
SELECT product_name, units_in_stock, contact_name, phone
FROM skytask.products
JOIN skytask.suppliers ON products.supplier_id = suppliers.supplier_id
WHERE units_in_stock < 25
ORDER BY units_in_stock;

-- 3. Клиенты, у которых нет ни одного заказа
SELECT company_name
FROM skytask.customers
LEFT JOIN skytask.orders ON customers.customer_id = orders.customer_id
WHERE order_id IS NULL;

-- 4. Товары, которые заказывали хотя бы один раз
SELECT product_name
FROM skytask.products
WHERE product_id IN (SELECT product_id FROM skytask.order_details);
