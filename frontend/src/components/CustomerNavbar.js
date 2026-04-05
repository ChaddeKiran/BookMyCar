import { Outlet } from "react-router-dom";

export default function CustomerNavbar() {
  // Use the single global navbar from App.js; just render customer routes here.
  return <Outlet />;
}
