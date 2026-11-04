CREATE TABLE order_items(
    id UUID PRIMARY KEY
    order_id UUID NOT NULL,
    product_id UUID NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    product_sku VARCHAR(50) NOT NULL,
    unit_price_cents BIGINT NOT NULL CHECK (unit_price_cents >= 0),
    quantity INT NOT NULL CHECK (quantity >= 0),
    total_cents INT NOT NULL CHECK (total_cents >= 0),

    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),

    CHECK (total_cents = unit_price_cents * quantity)
);
