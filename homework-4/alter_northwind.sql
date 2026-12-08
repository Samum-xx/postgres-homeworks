-- Изменения в БД Northwind

-- 1. Ограничение на unit_price: цена должна быть больше 0
ALTER TABLE products
    ADD CONSTRAINT chk_products_unit_price CHECK (unit_price > 0);

-- 2. Ограничение на discontinued: только 0 или 1
ALTER TABLE products
    ADD CONSTRAINT chk_products_discontinued CHECK (discontinued IN (0, 1));

-- 3. Новая таблица со всеми снятыми с продажи продуктами
CREATE TABLE discontinued_products (LIKE products INCLUDING ALL);

INSERT INTO discontinued_products
SELECT *
FROM products
WHERE discontinued = 1;

-- 4. Удаление снятых с продажи товаров с сохранением связи с order_details
-- 4.1. Снимаем внешний ключ
ALTER TABLE order_details
    DROP CONSTRAINT order_details_product_id_fkey;

-- 4.2. Удаляем снятые с продажи товары
DELETE FROM products
WHERE discontinued = 1;

-- 4.3. Возвращаем связь: старые строки не проверяем (NOT VALID),
-- но для новых записей целостность работает
ALTER TABLE order_details
    ADD CONSTRAINT order_details_product_id_fkey
    FOREIGN KEY (product_id) REFERENCES products (product_id)
    NOT VALID;
