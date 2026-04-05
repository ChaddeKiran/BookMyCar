import { Outlet } from "react-router-dom";

export default function HostNavbar() {
  // Host routes now use the global navbar defined in App.js.
  return <Outlet />;
}
