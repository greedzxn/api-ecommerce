CREATE TABLE orders (
    id UUID PRIMARY KEY,
    user_id UUID NOT NULL,
    status TEXT NOT NULL
        CHECK (status IN (
            'PENDING_PAYMENT','PAID', 'PROCESSING',
            'SHIPPED', 'DELIVERED', 'CANCELLED', 'EXPIRED')),
    subtotal_cents BIGINT NOT NULL CHECK (subtotal_cents >= 0),
    shipping_fee_cents BIGINT NOT NULL CHECK (shipping_fee_cents >= 0),
    discount_cents BIGINT NOT NULL CHECK (discount_cents >= 0),
    total_cents BIGINT NOT NULL CHECK (total_cents >= 0),
    
    shipping_recipient_name VARCHAR(150) NOT NULL,
    shipping_zip_code VARCHAR(10) NOT NULL,
    shipping_street VARCHAR(200) NOT NULL,
    shipping_number VARCHAR(20) NOT NULL,
    shipping_complement VARCHAR(100),
    shipping_neighborhood VARCHAR(100) NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(2) NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES users(id)
);