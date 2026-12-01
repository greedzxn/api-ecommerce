CREATE TABLE inventory_movements (
    id UUID PRIMARY KEY,
    product_id UUID NOT NULL,
    movement_type TEXT NOT NULL
        CHECK (movement_type IN ('RESTOCK', 'SALE', 'ADJUSTMENT', 'RETURN')),
    quantity INT NOT NULL CHECK (quantity > 0),
    description TEXT NOT NULL,
    reference_id UUID,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(product_id) REFERENCES products(id)
);