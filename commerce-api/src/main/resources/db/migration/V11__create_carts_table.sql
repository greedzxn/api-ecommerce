CREATE TABLE carts(
    id UUID PRIMARY KEY,
    user_id UUID NOT NULL,
    status TEXT NOT NULL
        CHECK (status IN ('ACTIVE', 'CONVERTED', 'ABANDONED')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE UNIQUE INDEX idx_carts_one_active_per_user
ON carts (user_id)
WHERE status = 'ACTIVE';