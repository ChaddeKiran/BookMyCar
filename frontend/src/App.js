import React, { useState } from 'react';
import { Link, NavLink, Route, Routes } from 'react-router-dom';
import { Navbar, Nav, NavDropdown } from 'react-bootstrap';
import './App.css';

import Home from './components/Home';
import HostHome from './components/HostHome';
import AdminHome from './components/AdminHome';
import Login from './components/Login';
import CustomerSignup from './components/CustomerSignup';

import favicon from './images/favicon-removebg-preview.png';
import  CustomerHome from './components/CustomerHome';
import Logout from './components/logout';
import { useSelector } from 'react-redux';
import HostSignup from './components/HostSignup';
import Hostsignup1 from './components/HostSignnup1';
import ViewCars from './components/ViewCars';
import AdminApproval from './components/AdminApproval';
import CustomerNavbar from './components/CustomerNavbar';
import AdminNavbar from './components/AdminNavbar';
import HostNavbar from './components/HostNavbar';
import AddCars from './components/AddCars';
import ApproveCar from './components/Approvecars';
import CarRegistrationForm from './components/AddCars1';
import SearchCars from './components/SearchCars';
import CustomerProfile from './components/CustomerProfile';
import UpdateCustomer from './components/UpdateProfile';
import ApproveBooking from './components/ApproveBooking';
import BookingDetails from './components/BookingDetails';
import PaymentGateway from './components/PaymentGateway';
import BookingStatus from './components/BookingStatus';
import CustomerRequests from './components/PendingBookings';
import GiveFeedback from './components/GiveFeedback';
import BookingHistory from './components/BookingHistory';
import ErrorPage from './components/ErrorPage';
import BookingDetailsForHost from './components/BookingDetailsForHost';
import Feedbacks from './components/feedbacks';

function App() {
      const mystate = useSelector((state) => state.logged);
      const [showDropdown, setShowDropdown] = useState(false);
      const loggedUserRaw = localStorage.getItem("loggedUser");
      const loggedUser = loggedUserRaw ? JSON.parse(loggedUserRaw) : null;
      const roleId = loggedUser?.role?.role_id;
      const roleHome =
        roleId === 1
          ? "/admin/adminhome"
          : roleId === 2
            ? "/host/hosthome"
            : roleId === 3
              ? "/customer/customerhome"
              : "/";
    
      return (
        <div>
        <Navbar className="navcol" expand="md">
          <div className="container">
            <Link to="/" className="navbar-brand d-flex align-items-center">
              <img
                src={favicon}
                alt="Book My Car Logo"
                width="90"
                height="40"
                className="d-inline-block align-text-top"
              />
              <span className="ms-2 fw-semibold">Book My Car</span>
            </Link>
            <Navbar.Toggle aria-controls="main-nav" />
            <Navbar.Collapse id="main-nav">
              <Nav className="ms-auto">
                {mystate.loggedIn && roleId ? (
                  <>
                    <NavLink to={roleHome} className="nav-link">
                      Dashboard
                    </NavLink>

                    {roleId === 1 && (
                      <>
                        <NavLink to="/admin/viewcars" className="nav-link">
                          Cars
                        </NavLink>
                        <NavLink to="/admin/bookingdetails" className="nav-link">
                          Bookings
                        </NavLink>
                        <NavLink to="/admin/carrequests" className="nav-link">
                          Car Requests
                        </NavLink>
                        <NavLink to="/admin/loginrequests" className="nav-link">
                          Login Requests
                        </NavLink>
                        <NavLink to="/admin/viewfeedback" className="nav-link">
                          Feedbacks
                        </NavLink>
                      </>
                    )}

                    {roleId === 2 && (
                      <>
                        <NavLink to="/host/addcars" className="nav-link">
                          Add Cars
                        </NavLink>
                        <NavLink to="/host/viewbooking" className="nav-link">
                          Requests
                        </NavLink>
                        <NavLink to="/host/hostbookings" className="nav-link">
                          Booking History
                        </NavLink>
                      </>
                    )}

                    {roleId === 3 && (
                      <>
                        <NavLink to="/customer/searchcars" className="nav-link">
                          Search Cars
                        </NavLink>
                        <NavLink to="/customer/bookingdetails" className="nav-link">
                          My Bookings
                        </NavLink>
                        <NavLink to="/customer/approvedbooking" className="nav-link">
                          Confirmed
                        </NavLink>
                        <NavLink to="/customer/profile" className="nav-link">
                          Profile
                        </NavLink>
                      </>
                    )}

                    <NavLink to="/logout" className="nav-link">
                      Logout
                    </NavLink>
                  </>
                ) : (
                  <>
                    <NavLink to="/" className="nav-link">
                      Home
                    </NavLink>
                    <NavLink to="/viewcars" className="nav-link">
                      Cars
                    </NavLink>
                    <NavDropdown
                      title="Register"
                      id="basic-nav-dropdown"
                      show={showDropdown}
                      onMouseEnter={() => setShowDropdown(true)}
                      onMouseLeave={() => setShowDropdown(false)}
                    >
                      <NavLink to="/customersignup" className="dropdown-item">
                        Customer
                      </NavLink>
                      <NavLink to="/hostsignup1" className="dropdown-item">
                        Host
                      </NavLink>
                    </NavDropdown>
                    <NavLink to="/login" className="nav-link">
                      Login
                    </NavLink>
                  </>
                )}
              </Nav>
            </Navbar.Collapse>
          </div>
        </Navbar>
     
    
    
   
      <Routes>
        <Route path="/" element={<Home/>} />
        <Route path="/login" element={<Login />} />
        <Route path="/logout" element={<Logout/>} />
        <Route path="/customersignup" element={<CustomerSignup />} />
        <Route path="/hostsignup" element={<HostSignup />} />
        <Route path="/hostsignup1" element={<Hostsignup1/>}/>
        <Route path="/viewcars" element={<ViewCars/>}/>
        <Route path="/errorpage" element={<ErrorPage/>}/>
        <Route path="/bookingStatus" element={<BookingStatus/>}/>
            {/* <Route path="/searchcars" element={<SearchCars/>}/> */}
       
    {/* Customer side */}
        <Route path ="/customer" element={<CustomerNavbar/>}>
             <Route path="customerhome" element={<CustomerHome />} />
             <Route path="viewcars" element={<ViewCars/>}/>
             <Route path="profile" element={<CustomerProfile/>}/>
             <Route path='updatecustomer' element={<UpdateCustomer/>}/>
             <Route path="searchcars" element={<SearchCars/>}/>
             <Route path="bookingdetails" element={<BookingDetails/>}/>
             <Route path="bookingStatus" element={<BookingStatus/>}/>
             <Route path="approvedbooking" element={<CustomerRequests/>}/>
             <Route path="givefeedback" element={<GiveFeedback/>}/>
             <Route path="bookinghistory" element={<BookingHistory/>}/>
            <Route path="payment" element={<PaymentGateway/>}/>
            
        </Route>
     {/* Admin side    */}
     <Route path ="/admin" element={<AdminNavbar/>}>
             <Route path="adminhome" element={<AdminHome />} />
             <Route path="bookingdetails" element={<BookingDetails/>}/>
             <Route path="viewfeedback" element={<Feedbacks/>}/>
             <Route path='carrequests' element={<ApproveCar/>}/> 
             <Route path="viewcars" element={<ViewCars/>}/>
             <Route path="loginrequests" element={<AdminApproval/>}/>
        </Route>
      {/* Host side    */}
      <Route path ="/host" element={<HostNavbar/>}>
             <Route path="hosthome" element={<HostHome />} />
             <Route path="viewcars" element={<ViewCars/>}/>
             <Route path="addcars" element={<CarRegistrationForm/>}/>
             <Route path="viewbooking" element={<ApproveBooking/>}/>
             <Route path="hostbookings" element={<BookingDetailsForHost/>}/>
          
        </Route>
        


      </Routes>

    </div>
  );
}

export default App;
