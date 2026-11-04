CREATE TABLE payment_events (
    id UUID PRIMARY KEY,
    payment_attempt_id UUID NOT NULL,
    provider_event_id TEXT NOT NULL,
    event_type TEXT NOT NULL,
    payload JSONB NOT NULL,
    processed BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (payment_attempt_id) REFERENCES payment_attempts(id),

    UNIQUE (payment_attempt_id, provider_event_id)
);