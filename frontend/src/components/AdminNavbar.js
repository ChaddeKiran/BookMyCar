import { Outlet } from "react-router-dom";

export default function AdminNavbar() {
  // Global navbar in App.js is now the single standard navbar.
  // This layout component just renders nested admin routes.
  return <Outlet />;
}