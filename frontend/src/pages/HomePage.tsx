import { Link } from "react-router-dom";

export default function HomePage() {
  return (
    <section className="space-y-6">
      <div className="rounded-xl border border-[var(--border-subtle)] bg-[var(--bg-surface)] p-6">
        <p className="text-sm font-medium text-[var(--accent-primary)]">
          Live Procurement Operations
        </p>
        <h1 className="mt-1 text-2xl font-bold text-[var(--text-primary)]">
          Check mandi readiness and protect your arrival slot
        </h1>
        <p className="mt-2 text-sm text-[var(--text-secondary)]">
          When yard counters, labour, or storage change, AgriQueue recalculates
          capacity, protects existing bookings, and explains every wait update.
        </p>

        <div className="mt-5 flex flex-wrap gap-3">
          <Link
            to="/farmer/booking"
            className="rounded-lg bg-[var(--accent-primary)] px-4 py-2.5 text-sm font-semibold text-white"
          >
            Book a Mandi Slot
          </Link>
          <Link
            to="/farmer/ticket"
            className="rounded-lg border border-[var(--border-subtle)] bg-white px-4 py-2.5 text-sm font-semibold text-[var(--text-primary)]"
          >
            View My QR Ticket
          </Link>
          <Link
            to="/staff"
            className="rounded-lg border border-[var(--border-subtle)] bg-white px-4 py-2.5 text-sm font-semibold text-[var(--text-primary)]"
          >
            Mandi Staff Console
          </Link>
        </div>
      </div>
    </section>
  );
}
