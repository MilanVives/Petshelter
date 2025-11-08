/**
 * Pet Detail Page Component
 * Educational MERN Stack Project
 */

import React, { useState, useEffect } from 'react';
import { useParams, useNavigate, Link } from 'react-router-dom';
import { petAPI } from '../services/api';
import { toast } from 'react-toastify';
import './PetDetail.css';

const PetDetail = () => {
  const { id } = useParams();
  const navigate = useNavigate();
  const [pet, setPet] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    fetchPet();
  }, [id]);

  const fetchPet = async () => {
    try {
      setLoading(true);
      const response = await petAPI.getById(id);
      setPet(response.data.data);
      setError(null);
    } catch (err) {
      console.error('Error fetching pet:', err);
      setError(err.userMessage || 'Failed to load pet details');
    } finally {
      setLoading(false);
    }
  };

  const handleDelete = async () => {
    if (!window.confirm(`Are you sure you want to remove ${pet.name} from the shelter? This action cannot be undone.`)) {
      return;
    }

    try {
      await petAPI.delete(id);
      toast.success(`${pet.name} has been removed from the shelter`);
      navigate('/pets');
    } catch (err) {
      console.error('Error deleting pet:', err);
      toast.error(err.userMessage || 'Failed to delete pet');
    }
  };

  if (loading) {
    return (
      <div className="pet-detail">
        <div className="container">
          <div className="loading">
            <div className="spinner"></div>
            <p>Loading pet details...</p>
          </div>
        </div>
      </div>
    );
  }

  if (error) {
    return (
      <div className="pet-detail">
        <div className="container">
          <div className="error">
            <h2>😔 Pet Not Found</h2>
            <p>{error}</p>
            <div className="error-actions">
              <Link to="/pets" className="back-button">
                ← Back to All Pets
              </Link>
              <button onClick={fetchPet} className="retry-button">
                Try Again
              </button>
            </div>
          </div>
        </div>
      </div>
    );
  }

  if (!pet) {
    return (
      <div className="pet-detail">
        <div className="container">
          <div className="error">
            <h2>Pet not found</h2>
            <Link to="/pets" className="back-button">← Back to All Pets</Link>
          </div>
        </div>
      </div>
    );
  }

  return (
    <div className="pet-detail">
      <div className="container">
        {/* Breadcrumb */}
        <nav className="breadcrumb">
          <Link to="/pets">All Pets</Link>
          <span>/</span>
          <span>{pet.name}</span>
        </nav>

        <div className="pet-detail-content">
          {/* Pet Image */}
          <div className="pet-image-section">
            <div className="pet-image">
              <img src={pet.imageUrl} alt={pet.name} />
              {pet.isAdopted && (
                <div className="adoption-banner">
                  <span>❤️ Adopted!</span>
                </div>
              )}
            </div>
          </div>

          {/* Pet Information */}
          <div className="pet-info-section">
            <div className="pet-header">
              <h1>{pet.name}</h1>
              <div className="pet-actions">
                <Link to={`/edit-pet/${pet._id}`} className="edit-button">
                  ✏️ Edit
                </Link>
                <button onClick={handleDelete} className="delete-button">
                  🗑️ Remove
                </button>
              </div>
            </div>

            <div className="pet-basic-info">
              <div className="info-item">
                <span className="label">Species:</span>
                <span className="value">{pet.species}</span>
              </div>
              <div className="info-item">
                <span className="label">Breed:</span>
                <span className="value">{pet.breed || 'Mixed'}</span>
              </div>
              {pet.age && (
                <div className="info-item">
                  <span className="label">Age:</span>
                  <span className="value">{pet.age} years old ({pet.ageCategory})</span>
                </div>
              )}
              <div className="info-item">
                <span className="label">Status:</span>
                <span className={`status ${pet.isAdopted ? 'adopted' : 'available'}`}>
                  {pet.isAdopted ? 'Adopted' : 'Available for Adoption'}
                </span>
              </div>
            </div>

            {pet.description && (
              <div className="pet-description">
                <h3>About {pet.name}</h3>
                <p>{pet.description}</p>
              </div>
            )}

            {/* Medical Information */}
            <div className="medical-info">
              <h3>Medical Information</h3>
              <div className="medical-items">
                <div className="medical-item">
                  <span className="medical-icon">{pet.isVaccinated ? '✅' : '❌'}</span>
                  <span>Vaccinated</span>
                </div>
                <div className="medical-item">
                  <span className="medical-icon">{pet.isNeutered ? '✅' : '❌'}</span>
                  <span>Spayed/Neutered</span>
                </div>
              </div>
              {pet.medicalNotes && (
                <div className="medical-notes">
                  <h4>Medical Notes:</h4>
                  <p>{pet.medicalNotes}</p>
                </div>
              )}
            </div>

            {/* Shelter Information */}
            <div className="shelter-info">
              <h3>Shelter Information</h3>
              <div className="info-item">
                <span className="label">Shelter:</span>
                <span className="value">{pet.shelter || 'Vives Pet Shelter'}</span>
              </div>
              <div className="info-item">
                <span className="label">Days in shelter:</span>
                <span className="value">{pet.daysInShelter} days</span>
              </div>
              <div className="info-item">
                <span className="label">Added on:</span>
                <span className="value">
                  {new Date(pet.createdAt).toLocaleDateString('en-US', {
                    year: 'numeric',
                    month: 'long',
                    day: 'numeric'
                  })}
                </span>
              </div>
              {pet.adoptionDate && (
                <div className="info-item">
                  <span className="label">Adoption date:</span>
                  <span className="value">
                    {new Date(pet.adoptionDate).toLocaleDateString('en-US', {
                      year: 'numeric',
                      month: 'long',
                      day: 'numeric'
                    })}
                  </span>
                </div>
              )}
            </div>

            {/* Action Buttons */}
            <div className="detail-actions">
              <Link to="/pets" className="back-button">
                ← Back to All Pets
              </Link>
              {!pet.isAdopted && (
                <div className="adoption-cta">
                  <p>💝 Interested in adopting {pet.name}?</p>
                  <p>This is a demo application for educational purposes.</p>
                </div>
              )}
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};

export default PetDetail;