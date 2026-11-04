CREATE TABLE order_status_history(
    id UUID PRIMARY KEY,
    order_id UUID NOT NULL,
    previous_status TEXT
        CHECK (previous_status IN ('PENDING_PAYMENT', 'PAID', 'PROCESSING', 'SHIPPED')),
    new_status TEXT NOT NULL
        CHECK (news_status IN ('PENDING_PAYMENT', 'PAID', 'PROCESSING', 'SHIPPED')),
    description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (order_id) REFERENCES orders(id),
);