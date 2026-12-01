CREATE TABLE payment_attempts (
    id UUID PRIMARY KEY,
    payment_id UUID NOT NULL,
    provider TEXT NOT NULL
        CHECK (provider IN ('SIMULATED', 'MERCADO_PAGO')),
    status TEXT NOT NULL
        CHECK (status IN ('PENDING', 'APPROVED', 'REJECTED', 'CANCELLED', 'ERROR')),
    amount_cents BIGINT NOT NULL CHECK (amount_cents >= 0),
    provider_payment_id TEXT,
    idempotency_key UUID NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (payment_id) REFERENCES payments(id),

    UNIQUE (provider, provider_payment_id)
);