/**
 * Lightweight offline check-in queue using localStorage + navigator.onLine (Phase 3).
 * Stores signed QR scan events locally when offline and syncs via /api/sync.
 */

const STORAGE_KEY = "agriqueue_offline_checkins";

export interface OfflineCheckinEvent {
  event_id: string;
  booking_id: number;
  device_id: string;
  scanned_at: string;
}

export function queueOfflineCheckin(event: OfflineCheckinEvent): void {
  const existing = getQueuedCheckins();
  existing.push(event);
  localStorage.setItem(STORAGE_KEY, JSON.stringify(existing));
}

export function getQueuedCheckins(): OfflineCheckinEvent[] {
  const raw = localStorage.getItem(STORAGE_KEY);
  if (!raw) return [];
  try {
    return JSON.parse(raw) as OfflineCheckinEvent[];
  } catch {
    return [];
  }
}

export function clearQueuedCheckins(): void {
  localStorage.removeItem(STORAGE_KEY);
}
