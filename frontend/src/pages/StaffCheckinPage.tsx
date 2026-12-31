export default function StaffCheckinPage() {
  return (
    <section className="space-y-4">
      <h1 className="text-xl font-bold text-[var(--text-primary)]">
        QR Gate Check-In (Offline-Ready)
      </h1>
      <p className="text-sm text-[var(--text-secondary)]">
        Scan farmer passes at the gate with offline localStorage queueing and conflict-safe sync.
      </p>
    </section>
  );
}
