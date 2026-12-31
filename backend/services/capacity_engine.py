from dataclasses import dataclass


@dataclass(frozen=True)
class CapacitySnapshot:
    """Physical and operational resource snapshot for a procurement centre (quintals)."""

    active_counter_rate: float
    labour_rate: float
    handling_rate: float
    max_storage: float
    current_stock: float
    confirmed_lifting: float
    reserved: float
    bardana_stock: float
    slot_hours: float
    slot_booked_qty: float


def compute_booking_room(snapshot: CapacitySnapshot) -> dict[str, float | str]:
    """Compute effective speed R and remaining booking room across all constraints."""
    speed_r = min(
        snapshot.active_counter_rate,
        snapshot.labour_rate,
        snapshot.handling_rate,
    )
    time_room = speed_r * snapshot.slot_hours - snapshot.slot_booked_qty
    storage_room = (
        snapshot.max_storage
        - snapshot.current_stock
        + snapshot.confirmed_lifting
        - snapshot.reserved
    )
    bag_room = snapshot.bardana_stock - snapshot.reserved
    booking_room = max(0.0, min(time_room, storage_room, bag_room))

    limiting_factor = "none"
    if booking_room <= 0:
        rooms = {
            "time": time_room,
            "storage": storage_room,
            "bardana": bag_room,
        }
        limiting_factor = min(rooms, key=rooms.get)

    return {
        "speed_r": speed_r,
        "time_room": time_room,
        "storage_room": storage_room,
        "bag_room": bag_room,
        "booking_room": booking_room,
        "limiting_factor": limiting_factor,
    }
