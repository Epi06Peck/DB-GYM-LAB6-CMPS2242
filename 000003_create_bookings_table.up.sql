CREATE TABLE bookings (
    id BIGSERIAL PRIMARY KEY,
    member_id BIGINT NOT NULL,
    class_id BIGINT NOT NULL,
    booked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(member_id) REFERENCES members(id) ON DELETE CASCADE,
    FOREIGN KEY(class_id) REFERENCES classes(id) ON DELETE CASCADE,

    UNIQUE(member_id, class_id)
);


