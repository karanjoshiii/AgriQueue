import { Link } from "react-router-dom";

export default function Navbar() {
  return (
    <header className="border-b border-[var(--border-subtle)] bg-[var(--bg-surface)]">
      <nav className="mx-auto flex max-w-5xl items-center justify-between px-4 py-3">
        <Link
          to="/"
          className="text-lg font-bold tracking-tight text-[var(--text-primary)]"
        >
          AgriQueue
        </Link>
        <div className="flex items-center gap-4 text-sm font-medium text-[var(--text-secondary)]">
          <Link to="/farmer" className="hover:text-[var(--text-primary)]">
            Farmer
          </Link>
          <Link to="/staff" className="hover:text-[var(--text-primary)]">
            Mandi Staff
          </Link>
          <Link to="/government" className="hover:text-[var(--text-primary)]">
            Oversight
          </Link>
          <Link
            to="/login"
            className="rounded-md border border-[var(--border-subtle)] px-3 py-1.5 text-[var(--text-primary)]"
          >
            Sign In
          </Link>
        </div>
      </nav>
    </header>
  );
}
