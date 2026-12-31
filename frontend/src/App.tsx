import { Route, Routes } from "react-router-dom";
import Navbar from "./components/Navbar";
import HomePage from "./pages/HomePage";
import LoginPage from "./pages/LoginPage";
import FarmerPage from "./pages/FarmerPage";
import FarmerBookingPage from "./pages/FarmerBookingPage";
import FarmerTicketPage from "./pages/FarmerTicketPage";
import StaffPage from "./pages/StaffPage";
import StaffRecoveryPage from "./pages/StaffRecoveryPage";
import StaffCheckinPage from "./pages/StaffCheckinPage";
import GovernmentPage from "./pages/GovernmentPage";

export default function App() {
  return (
    <div className="min-h-screen">
      <Navbar />
      <main className="mx-auto max-w-5xl px-4 py-6">
        <Routes>
          <Route path="/" element={<HomePage />} />
          <Route path="/login" element={<LoginPage />} />
          <Route path="/farmer" element={<FarmerPage />} />
          <Route path="/farmer/booking" element={<FarmerBookingPage />} />
          <Route path="/farmer/ticket" element={<FarmerTicketPage />} />
          <Route path="/staff" element={<StaffPage />} />
          <Route path="/staff/recovery" element={<StaffRecoveryPage />} />
          <Route path="/staff/checkin" element={<StaffCheckinPage />} />
          <Route path="/government" element={<GovernmentPage />} />
        </Routes>
      </main>
    </div>
  );
}
