# AgriQueue

> Adaptive Mandi Operations & Farmer Booking Protection

When mandi capacity drops after a farmer has booked a slot (a counter goes down, labour falls short, or storage fills up), farmers are left unsure about their wait time and whether their slot still holds.

AgriQueue is a decision-support and queue management platform for procurement centres, built as a hackathon project by **Team Fantastic Four**. It checks yard data freshness, recalculates real physical capacity, compares recovery options without mutating live records, protects existing bookings with clear fairness rules, and explains every change in plain language.

## Team (Fantastic Four)

| Member              | Role                                               |
| ------------------- | -------------------------------------------------- |
| Manav Setia         | Backend Architecture, Core Engines & APIs          |
| Karan Joshi         | Frontend Logic, API Integration & Offline Sync     |
| Manas Jha           | UI Design, Responsive Layouts & Staff Screens      |
| Krishna Sundriyal   | Database Schema, Seed Data & QA Testing            |

## Core Capabilities

- **DataGuard:** Tracks yard data freshness (`Fresh`, `Stale`, `Incomplete`) and flags conflicting staff updates. Unreliable data marks estimates provisional and pauses automatic rescheduling.
- **MandiPulse:** Computes live yard throughput from active counters, labour, and handling rates alongside storage room and bardana stock, then recommends nearby centres with spare capacity.
- **RecoveryLab:** Simulates disruption recovery options on an isolated copy of yard data and presents a Decision Explanation Panel before staff approve any live change.
- **BookingShield:** Protects checked-in farmers and bookings within a 30-minute arrival grace window, applies a 25% travel-time delay buffer to prevent alert spam, and never moves a slot without consent.
- **FarmerImpact:** Issues a signed QR time-slot gate pass at booking and generates plain-language Impact Receipts whenever wait time or queue position shifts.

## Tech Stack

| Layer        | Technology                                                 |
| ------------ | ---------------------------------------------------------- |
| Frontend     | Vite, React 19, TypeScript, Tailwind CSS v4, React Router  |
| Backend      | Python 3.11+, Flask, SQLAlchemy, Flask-JWT-Extended        |
| Database     | PostgreSQL (Neon)                                          |
| Live Updates | 5-second HTTP polling                                      |
| QR & Offline | `qrcode.react`, `localStorage`, `navigator.onLine`         |
| Testing      | `pytest`, Postman                                          |

## Project Structure

```text
AgriQueue/
├── backend/
│   ├── app.py                  # Flask app factory and health check
│   ├── config.py               # Environment configuration
│   ├── requirements.txt        # Python dependencies
│   ├── models/                 # SQLAlchemy models and schema.sql
│   ├── routes/                 # REST blueprints (auth, centres, bookings, queue, staff, government)
│   ├── services/               # Core engines (capacity, queue, fairness, recovery_lab, data_guard, audit)
│   ├── seed/                   # Demo procurement centre seed data
│   └── tests/                  # Automated pytest suite
└── frontend/
    ├── index.html              # Vite entry HTML
    ├── vite.config.ts          # Vite dev proxy and Tailwind plugin
    ├── package.json            # Frontend dependencies and scripts
    └── src/
        ├── App.tsx             # Client-side routes
        ├── components/         # Shared UI components
        ├── lib/                # API client, TypeScript types, offline helpers
        └── pages/              # Farmer, Staff, Government, and Login views
```

## Setup & Run

### First-Time Setup

**1. Backend**

```bash
cd backend
python -m venv venv
.\venv\Scripts\activate        # Windows (Linux/macOS: source venv/bin/activate)
pip install -r requirements.txt
cp .env.example .env           # Add your Neon DATABASE_URL and JWT_SECRET_KEY
python app.py
```

**2. Frontend**

```bash
cd frontend
npm install
cp .env.example .env
npm run dev
```

### Running Again Later

1. Activate `backend/venv` and run `python app.py` inside `backend/`.
2. Run `npm run dev` inside `frontend/`.
3. Open `http://localhost:3000`.

### Running Tests

```bash
cd backend
pytest
```

## License

This project is licensed under the [MIT License](LICENSE).
