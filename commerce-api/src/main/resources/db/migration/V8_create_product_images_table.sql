CREATE TABLE product_images (
    id UUID PRIMARY KEY,
    product_id UUID NOT NULL,
    image_url TEXT NOT NULL,
    position INT NOT NULL CHECK (position > 0),
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    
    FOREIGN KEY (product_id) REFERENCES products(id),
    UNIQUE (product_id, position)
);

CREATE UNIQUE INDEX idx_product_images_primary
ON product_images (product_id)
WHERE is_primary = TRUE;