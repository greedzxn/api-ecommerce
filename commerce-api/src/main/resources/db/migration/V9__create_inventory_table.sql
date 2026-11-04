CREATE TABLE inventory (
    product_id UUID PRIMARY KEY,
    quantity_on_hand INT NOT NULL CHECK (quantity_on_hand >= 0),
    quantity_reserved INT NOT NULL CHECK (quantity_reserved >= 0) CHECK (quantity_reserved <= quantity_on_hand),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (product_id) REFERENCES products(id)
):