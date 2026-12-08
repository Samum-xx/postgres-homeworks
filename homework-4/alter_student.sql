-- Те же изменения в учебной базе (skytask)

ALTER TABLE skytask.products
    ADD CONSTRAINT chk_products_unit_price CHECK (unit_price > 0);

ALTER TABLE skytask.products
    ADD CONSTRAINT chk_products_discontinued CHECK (discontinued IN (0, 1));

CREATE TABLE skytask.discontinued_products (LIKE skytask.products INCLUDING ALL);

INSERT INTO skytask.discontinued_products
SELECT *
FROM skytask.products
WHERE discontinued = 1;

ALTER TABLE skytask.order_details
    DROP CONSTRAINT order_details_product_id_fkey;

DELETE FROM skytask.products
WHERE discontinued = 1;

ALTER TABLE skytask.order_details
    ADD CONSTRAINT order_details_product_id_fkey
    FOREIGN KEY (product_id) REFERENCES skytask.products (product_id)
    NOT VALID;
