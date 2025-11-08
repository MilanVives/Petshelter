/**
 * Home Page Component
 * Educational MERN Stack Project
 */

import React, { useState, useEffect } from 'react';
import { Link } from 'react-router-dom';
import { petAPI } from '../services/api';
import './Home.css';

const Home = () => {
  const [stats, setStats] = useState(null);
  const [recentPets, setRecentPets] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    fetchHomeData();
  }, []);

  const fetchHomeData = async () => {
    try {
      setLoading(true);
      const [statsResponse, petsResponse] = await Promise.all([
        petAPI.getStats(),
        petAPI.getAll({ limit: 6 })
      ]);

      setStats(statsResponse.data.data);
      setRecentPets(petsResponse.data.data);
      setError(null);
    } catch (err) {
      console.error('Error fetching home data:', err);
      setError('Failed to load data. Please try again later.');
    } finally {
      setLoading(false);
    }
  };

  if (loading) {
    return (
      <div className="home">
        <div className="container">
          <div className="loading">
            <div className="spinner"></div>
            <p>Loading shelter information...</p>
          </div>
        </div>
      </div>
    );
  }

  if (error) {
    return (
      <div className="home">
        <div className="container">
          <div className="error">
            <p>{error}</p>
            <button onClick={fetchHomeData} className="retry-button">
              Try Again
            </button>
          </div>
        </div>
      </div>
    );
  }

  return (
    <div className="home">
      <div className="container">
        {/* Hero Section */}
        <section className="hero">
          <div className="hero-content">
            <h1>🐾 Welcome to Pet Shelter</h1>
            <h2>Educational MERN Stack Project</h2>
            <p>
              Learn modern web development with containerization and orchestration.
              This application demonstrates a complete 3-tier architecture using
              MongoDB, Express.js, React.js, and Node.js.
            </p>
            <div className="hero-actions">
              <Link to="/pets" className="cta-button primary">
                View All Pets
              </Link>
              <Link to="/add-pet" className="cta-button secondary">
                Add New Pet
              </Link>
            </div>
          </div>
        </section>

        {/* Statistics Section */}
        {stats && (
          <section className="stats-section">
            <h3>Shelter Statistics</h3>
            <div className="stats-grid">
              <div className="stat-card">
                <div className="stat-icon">🏠</div>
                <div className="stat-number">{stats.totalPets}</div>
                <div className="stat-label">Total Pets</div>
              </div>
              <div className="stat-card">
                <div className="stat-icon">❤️</div>
                <div className="stat-number">{stats.adoptedPets}</div>
                <div className="stat-label">Adopted</div>
              </div>
              <div className="stat-card">
                <div className="stat-icon">🔍</div>
                <div className="stat-number">{stats.availablePets}</div>
                <div className="stat-label">Available</div>
              </div>
              <div className="stat-card">
                <div className="stat-icon">📊</div>
                <div className="stat-number">{stats.adoptionRate}%</div>
                <div className="stat-label">Adoption Rate</div>
              </div>
            </div>
          </section>
        )}

        {/* Recent Pets Section */}
        {recentPets.length > 0 && (
          <section className="recent-pets">
            <div className="section-header">
              <h3>Recent Arrivals</h3>
              <Link to="/pets" className="view-all-link">
                View All Pets →
              </Link>
            </div>
            <div className="pets-grid">
              {recentPets.map(pet => (
                <Link to={`/pets/${pet._id}`} key={pet._id} className="pet-card">
                  <div className="pet-image">
                    <img src={pet.imageUrl} alt={pet.name} />
                    {pet.isAdopted && (
                      <span className="adoption-badge">Adopted</span>
                    )}
                  </div>
                  <div className="pet-info">
                    <h4>{pet.name}</h4>
                    <p>{pet.species} • {pet.breed}</p>
                    {pet.age && <p>{pet.age} years old</p>}
                  </div>
                </Link>
              ))}
            </div>
          </section>
        )}

        {/* Educational Info Section */}
        <section className="educational-info">
          <h3>About This Project</h3>
          <div className="info-grid">
            <div className="info-card">
              <h4>🎓 Educational Purpose</h4>
              <p>
                This project is designed for Computer Science students at Vives University College
                to learn modern web development practices and DevOps techniques.
              </p>
            </div>
            <div className="info-card">
              <h4>🛠️ Technology Stack</h4>
              <p>
                Built with the MERN stack (MongoDB, Express.js, React.js, Node.js) and
                containerized with Docker for deployment flexibility.
              </p>
            </div>
            <div className="info-card">
              <h4>☸️ DevOps Learning</h4>
              <p>
                Learn containerization with Docker, orchestration with Docker Compose,
                and production deployment with Kubernetes.
              </p>
            </div>
          </div>
        </section>
      </div>
    </div>
  );
};

export default Home;