-- AgriQueue PostgreSQL Schema
-- All timestamps are stored in UTC; quantities are in quintals.

CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    mobile VARCHAR(15) NOT NULL UNIQUE,
    role VARCHAR(20) NOT NULL CHECK (role IN ('farmer', 'staff', 'government')),
    centre_id INTEGER,
    consent_accepted BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS centres (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    district VARCHAR(100) NOT NULL,
    open_time TIME NOT NULL,
    close_time TIME NOT NULL,
    grace_minutes INTEGER NOT NULL DEFAULT 30 CHECK (grace_minutes >= 0)
);

CREATE TABLE IF NOT EXISTS counters (
    id SERIAL PRIMARY KEY,
    centre_id INTEGER NOT NULL REFERENCES centres(id) ON DELETE CASCADE,
    name VARCHAR(60) NOT NULL,
    rate_qtl_per_hour NUMERIC(10, 2) NOT NULL CHECK (rate_qtl_per_hour >= 0),
    status VARCHAR(25) NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'temporarily_down', 'down'))
);

CREATE TABLE IF NOT EXISTS centre_resources (
    centre_id INTEGER PRIMARY KEY REFERENCES centres(id) ON DELETE CASCADE,
    labour_rate NUMERIC(10, 2) NOT NULL CHECK (labour_rate >= 0),
    handling_rate NUMERIC(10, 2) NOT NULL CHECK (handling_rate >= 0),
    max_storage NUMERIC(12, 2) NOT NULL CHECK (max_storage >= 0),
    current_stock NUMERIC(12, 2) NOT NULL DEFAULT 0 CHECK (current_stock >= 0),
    confirmed_lifting NUMERIC(12, 2) NOT NULL DEFAULT 0 CHECK (confirmed_lifting >= 0),
    lifting_eta TIMESTAMPTZ,
    bardana_stock NUMERIC(12, 2) NOT NULL DEFAULT 0 CHECK (bardana_stock >= 0),
    verified_at TIMESTAMPTZ,
    verified_by INTEGER REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS resource_history (
    id SERIAL PRIMARY KEY,
    centre_id INTEGER NOT NULL REFERENCES centres(id) ON DELETE CASCADE,
    resource VARCHAR(60) NOT NULL,
    old_value TEXT,
    new_value TEXT NOT NULL,
    actor INTEGER REFERENCES users(id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS slots (
    id SERIAL PRIMARY KEY,
    centre_id INTEGER NOT NULL REFERENCES centres(id) ON DELETE CASCADE,
    slot_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_slots_centre_date ON slots(centre_id, slot_date);

CREATE TABLE IF NOT EXISTS bookings (
    id SERIAL PRIMARY KEY,
    farmer_id INTEGER NOT NULL REFERENCES users(id),
    slot_id INTEGER NOT NULL REFERENCES slots(id),
    crop VARCHAR(80) NOT NULL,
    qty NUMERIC(10, 2) NOT NULL CHECK (qty > 0),
    expected_travel_minutes INTEGER CHECK (expected_travel_minutes > 0),
    token VARCHAR(30) NOT NULL,
    status VARCHAR(25) NOT NULL DEFAULT 'booked' CHECK (
        status IN ('booked', 'checked_in', 'weighed', 'completed', 'delayed', 'waitlisted', 'cancelled')
    ),
    reschedule_count INTEGER NOT NULL DEFAULT 0 CHECK (reschedule_count >= 0),
    idempotency_key VARCHAR(100) NOT NULL,
    est_start TIMESTAMPTZ,
    est_completion TIMESTAMPTZ,
    checked_in_at TIMESTAMPTZ,
    weighed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (farmer_id, idempotency_key)
);

CREATE INDEX IF NOT EXISTS idx_bookings_slot_status ON bookings(slot_id, status);

CREATE TABLE IF NOT EXISTS reschedule_offers (
    id SERIAL PRIMARY KEY,
    booking_id INTEGER NOT NULL REFERENCES bookings(id) ON DELETE CASCADE,
    old_slot_id INTEGER NOT NULL REFERENCES slots(id),
    new_slot_id INTEGER NOT NULL REFERENCES slots(id),
    reason TEXT NOT NULL,
    response VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (response IN ('pending', 'accepted', 'declined', 'expired')),
    offered_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ NOT NULL,
    responded_at TIMESTAMPTZ
);

CREATE TABLE IF NOT EXISTS checkin_events (
    event_id VARCHAR(100) PRIMARY KEY,
    booking_id INTEGER NOT NULL REFERENCES bookings(id),
    device_id VARCHAR(100) NOT NULL,
    scanned_at TIMESTAMPTZ NOT NULL,
    synced_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    result VARCHAR(30) NOT NULL
);

CREATE TABLE IF NOT EXISTS queue_events (
    id SERIAL PRIMARY KEY,
    booking_id INTEGER NOT NULL REFERENCES bookings(id) ON DELETE CASCADE,
    event_type VARCHAR(40) NOT NULL,
    trigger_id INTEGER,
    old_position INTEGER,
    new_position INTEGER,
    old_eta TIMESTAMPTZ,
    new_eta TIMESTAMPTZ,
    reason_code VARCHAR(50) NOT NULL,
    reason TEXT NOT NULL,
    actor INTEGER REFERENCES users(id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS simulation_runs (
    id SERIAL PRIMARY KEY,
    centre_id INTEGER NOT NULL REFERENCES centres(id),
    scenario VARCHAR(80) NOT NULL,
    input_snapshot JSONB NOT NULL,
    result JSONB NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS notifications (
    id SERIAL PRIMARY KEY,
    booking_id INTEGER NOT NULL REFERENCES bookings(id) ON DELETE CASCADE,
    type VARCHAR(40) NOT NULL,
    message TEXT NOT NULL,
    delivery_status VARCHAR(25) NOT NULL DEFAULT 'pending',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS weighings (
    id SERIAL PRIMARY KEY,
    booking_id INTEGER NOT NULL REFERENCES bookings(id),
    weight NUMERIC(10, 2) NOT NULL CHECK (weight > 0),
    moisture NUMERIC(5, 2) CHECK (moisture >= 0 AND moisture <= 100),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS procurement_events (
    id SERIAL PRIMARY KEY,
    booking_id INTEGER NOT NULL REFERENCES bookings(id),
    stage VARCHAR(30) NOT NULL CHECK (stage IN ('weighed', 'accepted', 'rejected', 'lifting_completed')),
    actor INTEGER REFERENCES users(id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS payment_events (
    id SERIAL PRIMARY KEY,
    booking_id INTEGER NOT NULL REFERENCES bookings(id),
    stage VARCHAR(30) NOT NULL CHECK (stage IN ('pending', 'processing', 'approved', 'paid')),
    amount NUMERIC(12, 2) NOT NULL CHECK (amount >= 0),
    actor INTEGER REFERENCES users(id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
