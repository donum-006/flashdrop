CREATE TABLE events (
                        id         BIGINT       GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                        name       VARCHAR(200) NOT NULL,
                        starts_at  TIMESTAMPTZ  NOT NULL,
                        created_at TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);

CREATE TABLE seats (
                       id          BIGINT      GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                       event_id    BIGINT      NOT NULL REFERENCES events(id) ON DELETE CASCADE,
                       seat_code   VARCHAR(32) NOT NULL,
                       status      VARCHAR(20) NOT NULL DEFAULT 'FREE',
                       price_cents BIGINT      NOT NULL,
                       CONSTRAINT uq_seats_event_seat_code UNIQUE (event_id, seat_code),
                       CONSTRAINT chk_seats_status CHECK (status IN ('FREE', 'HELD', 'BOOKED')),
                       CONSTRAINT chk_seats_price_non_negative CHECK (price_cents >= 0)
);

CREATE TABLE seat_holds (
                            id         BIGINT       GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                            seat_id    BIGINT       NOT NULL REFERENCES seats(id) ON DELETE CASCADE,
                            holder_ref VARCHAR(100) NOT NULL,
                            status     VARCHAR(20)  NOT NULL,
                            expires_at TIMESTAMPTZ  NOT NULL,
                            created_at TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
                            CONSTRAINT chk_seat_holds_status CHECK (status IN ('ACTIVE', 'CONFIRMED', 'EXPIRED', 'RELEASED'))
);

CREATE INDEX idx_seats_event_status ON seats (event_id, status);
CREATE INDEX idx_seat_holds_seat_status ON seat_holds (seat_id, status);
CREATE INDEX idx_seat_holds_expires_at ON seat_holds (expires_at) WHERE status = 'ACTIVE';