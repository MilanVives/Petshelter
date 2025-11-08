/**
 * Header Component - Navigation and branding
 * Educational MERN Stack Project
 */

import React from 'react';
import { Link, useLocation } from 'react-router-dom';
import './Header.css';

const Header = () => {
  const location = useLocation();

  const isActiveLink = (path) => {
    if (path === '/') {
      return location.pathname === '/';
    }
    return location.pathname.startsWith(path);
  };

  return (
    <header className="header">
      <div className="container">
        <Link to="/" className="logo">
          <span className="logo-icon">🐾</span>
          <span className="logo-text">Pet Shelter</span>
        </Link>

        <nav className="nav">
          <Link 
            to="/" 
            className={`nav-link ${isActiveLink('/') ? 'active' : ''}`}
          >
            Home
          </Link>
          <Link 
            to="/pets" 
            className={`nav-link ${isActiveLink('/pets') ? 'active' : ''}`}
          >
            All Pets
          </Link>
          <Link 
            to="/add-pet" 
            className={`nav-link ${isActiveLink('/add-pet') ? 'active' : ''}`}
          >
            Add Pet
          </Link>
          <Link 
            to="/statistics" 
            className={`nav-link ${isActiveLink('/statistics') ? 'active' : ''}`}
          >
            Statistics
          </Link>
        </nav>

        <div className="header-info">
          <span className="university">Vives University College</span>
        </div>
      </div>
    </header>
  );
};

export default Header;