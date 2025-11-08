/**
 * Footer Component - Site footer with educational information
 * Educational MERN Stack Project
 */

import React from 'react';
import './Footer.css';

const Footer = () => {
  return (
    <footer className="footer">
      <div className="container">
        <div className="footer-content">
          <div className="footer-section">
            <h3>🐾 Pet Shelter</h3>
            <p>Educational MERN Stack Project</p>
            <p>Teaching containerization and orchestration</p>
          </div>

          <div className="footer-section">
            <h4>Technology Stack</h4>
            <ul>
              <li>MongoDB - Database</li>
              <li>Express.js - Backend API</li>
              <li>React.js - Frontend</li>
              <li>Node.js - Runtime</li>
            </ul>
          </div>

          <div className="footer-section">
            <h4>DevOps Tools</h4>
            <ul>
              <li>Docker - Containerization</li>
              <li>Docker Compose - Local orchestration</li>
              <li>Kubernetes - Production orchestration</li>
              <li>Environment management</li>
            </ul>
          </div>

          <div className="footer-section">
            <h4>Educational Info</h4>
            <p><strong>Author:</strong> Milan Dima</p>
            <p><strong>Email:</strong> milan.dima@vives.be</p>
            <p><strong>Institution:</strong> Vives University College</p>
            <p><strong>License:</strong> Creative Commons BY 4.0</p>
          </div>
        </div>

        <div className="footer-bottom">
          <p>&copy; 2024 Vives University College - Computer Science Educational Project</p>
          <p>This project is designed for learning purposes and demonstrates modern web development practices.</p>
        </div>
      </div>
    </footer>
  );
};

export default Footer;