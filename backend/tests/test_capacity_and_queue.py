from services.capacity_engine import CapacitySnapshot, compute_booking_room


def test_centre_a_capacity_room():
    snapshot = CapacitySnapshot(
        active_counter_rate=60.0,
        labour_rate=65.0,
        handling_rate=55.0,
        max_storage=1000.0,
        current_stock=900.0,
        confirmed_lifting=0.0,
        reserved=0.0,
        bardana_stock=200.0,
        slot_hours=2.0,
        slot_booked_qty=0.0,
    )
    result = compute_booking_room(snapshot)
    assert result["speed_r"] == 55.0
    assert result["time_room"] == 110.0
    assert result["storage_room"] == 100.0
    assert result["booking_room"] == 100.0


def test_centre_b_zero_bardana_blocks_bookings():
    snapshot = CapacitySnapshot(
        active_counter_rate=60.0,
        labour_rate=65.0,
        handling_rate=55.0,
        max_storage=1000.0,
        current_stock=900.0,
        confirmed_lifting=0.0,
        reserved=0.0,
        bardana_stock=0.0,
        slot_hours=2.0,
        slot_booked_qty=0.0,
    )
    result = compute_booking_room(snapshot)
    assert result["booking_room"] == 0.0
    assert result["limiting_factor"] == "bardana"
