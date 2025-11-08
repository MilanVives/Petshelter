/**
 * Statistics Page Component
 * Educational MERN Stack Project
 */

import React, { useState, useEffect } from 'react';
import { petAPI } from '../services/api';
import './Statistics.css';

const Statistics = () => {
  const [stats, setStats] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    fetchStats();
  }, []);

  const fetchStats = async () => {
    try {
      setLoading(true);
      const response = await petAPI.getStats();
      setStats(response.data.data);
      setError(null);
    } catch (err) {
      console.error('Error fetching statistics:', err);
      setError(err.userMessage || 'Failed to load statistics');
    } finally {
      setLoading(false);
    }
  };

  if (loading) {
    return (
      <div className="statistics">
        <div className="container">
          <div className="loading">
            <div className="spinner"></div>
            <p>Loading statistics...</p>
          </div>
        </div>
      </div>
    );
  }

  if (error) {
    return (
      <div className="statistics">
        <div className="container">
          <div className="error">
            <p>{error}</p>
            <button onClick={fetchStats} className="retry-button">
              Try Again
            </button>
          </div>
        </div>
      </div>
    );
  }

  return (
    <div className="statistics">
      <div className="container">
        <div className="page-header">
          <h1>📊 Shelter Statistics</h1>
          <p>Overview of pets in our care</p>
        </div>

        {stats && (
          <>
            {/* Main Statistics */}
            <div className="stats-overview">
              <div className="stat-card primary">
                <div className="stat-icon">🏠</div>
                <div className="stat-content">
                  <div className="stat-number">{stats.totalPets}</div>
                  <div className="stat-label">Total Pets</div>
                </div>
              </div>

              <div className="stat-card success">
                <div className="stat-icon">❤️</div>
                <div className="stat-content">
                  <div className="stat-number">{stats.adoptedPets}</div>
                  <div className="stat-label">Adopted</div>
                </div>
              </div>

              <div className="stat-card info">
                <div className="stat-icon">🔍</div>
                <div className="stat-content">
                  <div className="stat-number">{stats.availablePets}</div>
                  <div className="stat-label">Available</div>
                </div>
              </div>

              <div className="stat-card warning">
                <div className="stat-icon">📈</div>
                <div className="stat-content">
                  <div className="stat-number">{stats.adoptionRate}%</div>
                  <div className="stat-label">Adoption Rate</div>
                </div>
              </div>
            </div>

            {/* Species Breakdown */}
            {stats.speciesBreakdown && stats.speciesBreakdown.length > 0 && (
              <div className="species-section">
                <h2>Species Breakdown</h2>
                <div className="species-grid">
                  {stats.speciesBreakdown.map((species) => (
                    <div key={species._id} className="species-card">
                      <div className="species-header">
                        <h3>
                          {getSpeciesEmoji(species._id)} {species._id}
                        </h3>
                        <span className="total-count">{species.count} total</span>
                      </div>
                      
                      <div className="species-stats">
                        <div className="species-stat">
                          <span className="species-label">Available:</span>
                          <span className="species-value available">
                            {species.count - species.adopted}
                          </span>
                        </div>
                        <div className="species-stat">
                          <span className="species-label">Adopted:</span>
                          <span className="species-value adopted">
                            {species.adopted}
                          </span>
                        </div>
                      </div>

                      <div className="adoption-rate">
                        <div className="rate-label">
                          Adoption Rate: {species.count > 0 ? Math.round((species.adopted / species.count) * 100) : 0}%
                        </div>
                        <div className="rate-bar">
                          <div 
                            className="rate-progress"
                            style={{ 
                              width: `${species.count > 0 ? (species.adopted / species.count) * 100 : 0}%` 
                            }}
                          ></div>
                        </div>
                      </div>
                    </div>
                  ))}
                </div>
              </div>
            )}

            {/* Success Stories */}
            <div className="success-section">
              <h2>Success Stories</h2>
              <div className="success-grid">
                <div className="success-card">
                  <div className="success-icon">🎉</div>
                  <h3>Happy Adoptions</h3>
                  <p className="success-number">{stats.adoptedPets}</p>
                  <p>Pets have found their forever homes through our shelter!</p>
                </div>

                <div className="success-card">
                  <div className="success-icon">🏆</div>
                  <h3>Success Rate</h3>
                  <p className="success-number">{stats.adoptionRate}%</p>
                  <p>Of our pets have been successfully adopted and are living happy lives.</p>
                </div>

                <div className="success-card">
                  <div className="success-icon">📅</div>
                  <h3>Currently Available</h3>
                  <p className="success-number">{stats.availablePets}</p>
                  <p>Wonderful pets are waiting for their special someone to take them home.</p>
                </div>
              </div>
            </div>

            {/* Educational Note */}
            <div className="educational-note">
              <h3>📚 Educational Purpose</h3>
              <p>
                This statistics dashboard demonstrates data visualization in a MERN stack application.
                The data shown here reflects the current state of our pet database and updates in real-time
                as pets are added, adopted, or their information is updated.
              </p>
              <p>
                <strong>Learning Objectives:</strong> Database aggregation, real-time data display,
                responsive design, and user-friendly data presentation.
              </p>
            </div>
          </>
        )}
      </div>
    </div>
  );
};

// Helper function to get emoji for species
const getSpeciesEmoji = (species) => {
  const emojiMap = {
    'Dog': '🐕',
    'Cat': '🐱',
    'Bird': '🐦',
    'Rabbit': '🐰',
    'Hamster': '🐹',
    'Fish': '🐠',
    'Other': '🐾'
  };
  return emojiMap[species] || '🐾';
};

export default Statistics;