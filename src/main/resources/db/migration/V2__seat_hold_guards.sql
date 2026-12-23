CREATE UNIQUE INDEX uq_seat_holds_one_active_per_seat
    ON seat_holds (seat_id)
    WHERE status = 'ACTIVE';