/**
 * Pet List Page Component
 * Educational MERN Stack Project
 */

import React, { useState, useEffect } from 'react';
import { Link } from 'react-router-dom';
import { petAPI } from '../services/api';
import { toast } from 'react-toastify';
import './PetList.css';

const PetList = () => {
  const [pets, setPets] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [filters, setFilters] = useState({
    species: '',
    isAdopted: ''
  });

  useEffect(() => {
    fetchPets();
  }, [filters]);

  const fetchPets = async () => {
    try {
      setLoading(true);
      const response = await petAPI.getAll(filters);
      setPets(response.data.data);
      setError(null);
    } catch (err) {
      console.error('Error fetching pets:', err);
      setError(err.userMessage || 'Failed to load pets');
      toast.error('Failed to load pets');
    } finally {
      setLoading(false);
    }
  };

  const handleFilterChange = (filterName, value) => {
    setFilters(prev => ({
      ...prev,
      [filterName]: value
    }));
  };

  const handleDeletePet = async (petId, petName) => {
    if (!window.confirm(`Are you sure you want to remove ${petName} from the shelter?`)) {
      return;
    }

    try {
      await petAPI.delete(petId);
      setPets(pets.filter(pet => pet._id !== petId));
      toast.success(`${petName} has been removed from the shelter`);
    } catch (err) {
      console.error('Error deleting pet:', err);
      toast.error(err.userMessage || 'Failed to delete pet');
    }
  };

  if (loading) {
    return (
      <div className="pet-list">
        <div className="container">
          <div className="loading">
            <div className="spinner"></div>
            <p>Loading pets...</p>
          </div>
        </div>
      </div>
    );
  }

  return (
    <div className="pet-list">
      <div className="container">
        <div className="page-header">
          <h1>🐾 All Pets in Shelter</h1>
          <Link to="/add-pet" className="add-pet-button">
            + Add New Pet
          </Link>
        </div>

        {/* Filters */}
        <div className="filters">
          <div className="filter-group">
            <label htmlFor="species-filter">Species:</label>
            <select
              id="species-filter"
              value={filters.species}
              onChange={(e) => handleFilterChange('species', e.target.value)}
            >
              <option value="">All Species</option>
              <option value="Dog">Dogs</option>
              <option value="Cat">Cats</option>
              <option value="Bird">Birds</option>
              <option value="Rabbit">Rabbits</option>
              <option value="Hamster">Hamsters</option>
              <option value="Fish">Fish</option>
              <option value="Other">Other</option>
            </select>
          </div>

          <div className="filter-group">
            <label htmlFor="adoption-filter">Status:</label>
            <select
              id="adoption-filter"
              value={filters.isAdopted}
              onChange={(e) => handleFilterChange('isAdopted', e.target.value)}
            >
              <option value="">All Pets</option>
              <option value="false">Available</option>
              <option value="true">Adopted</option>
            </select>
          </div>
        </div>

        {/* Error State */}
        {error && (
          <div className="error">
            <p>{error}</p>
            <button onClick={fetchPets} className="retry-button">
              Try Again
            </button>
          </div>
        )}

        {/* Pet Grid */}
        {pets.length > 0 ? (
          <div className="pets-grid">
            {pets.map(pet => (
              <div key={pet._id} className="pet-card">
                <Link to={`/pets/${pet._id}`} className="pet-link">
                  <div className="pet-image">
                    <img src={pet.imageUrl} alt={pet.name} />
                    {pet.isAdopted && (
                      <span className="adoption-badge">Adopted</span>
                    )}
                  </div>
                  <div className="pet-info">
                    <h3>{pet.name}</h3>
                    <p className="species-breed">{pet.species} • {pet.breed}</p>
                    {pet.age && <p className="age">{pet.age} years old</p>}
                    {pet.description && (
                      <p className="description">
                        {pet.description.length > 100
                          ? `${pet.description.substring(0, 100)}...`
                          : pet.description}
                      </p>
                    )}
                  </div>
                </Link>
                
                <div className="pet-actions">
                  <Link to={`/edit-pet/${pet._id}`} className="edit-button">
                    Edit
                  </Link>
                  <button
                    onClick={() => handleDeletePet(pet._id, pet.name)}
                    className="delete-button"
                  >
                    Remove
                  </button>
                </div>
              </div>
            ))}
          </div>
        ) : (
          !loading && (
            <div className="empty-state">
              <div className="empty-icon">🐕</div>
              <h3>No pets found</h3>
              <p>
                {Object.values(filters).some(filter => filter)
                  ? 'No pets match your current filters. Try adjusting your search criteria.'
                  : 'The shelter is empty. Add some pets to get started!'
                }
              </p>
              <Link to="/add-pet" className="add-pet-button">
                Add First Pet
              </Link>
            </div>
          )
        )}

        {/* Results Summary */}
        {pets.length > 0 && (
          <div className="results-summary">
            <p>Showing {pets.length} pet{pets.length !== 1 ? 's' : ''}</p>
          </div>
        )}
      </div>
    </div>
  );
};

export default PetList;