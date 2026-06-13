CREATE TABLE payments (
                          id BIGSERIAL PRIMARY KEY,

                          order_id BIGINT NOT NULL,
                          customer_id BIGINT NOT NULL,

                          amount NUMERIC(19, 2) NOT NULL,

                          method VARCHAR(50) NOT NULL,
                          status VARCHAR(50) NOT NULL,

                          transaction_reference VARCHAR(255) NOT NULL UNIQUE,

                          created_at TIMESTAMP NOT NULL,
                          updated_at TIMESTAMP NOT NULL
);

CREATE UNIQUE INDEX idx_payments_order_id ON payments(order_id);
CREATE INDEX idx_payments_customer_id ON payments(customer_id);
CREATE INDEX idx_payments_status ON payments(status);