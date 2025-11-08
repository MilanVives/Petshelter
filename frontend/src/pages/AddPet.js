/**
 * Add Pet Page Component
 * Educational MERN Stack Project
 */

import React, { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { petAPI } from '../services/api';
import { toast } from 'react-toastify';
import './PetForm.css';

const AddPet = () => {
  const navigate = useNavigate();
  const [loading, setLoading] = useState(false);
  const [formData, setFormData] = useState({
    name: '',
    species: '',
    breed: '',
    age: '',
    description: '',
    imageUrl: '',
    isVaccinated: false,
    isNeutered: false,
    medicalNotes: ''
  });

  const handleChange = (e) => {
    const { name, value, type, checked } = e.target;
    setFormData(prev => ({
      ...prev,
      [name]: type === 'checkbox' ? checked : value
    }));
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setLoading(true);

    try {
      // Prepare data (convert age to number, remove empty fields)
      const petData = {
        ...formData,
        age: formData.age ? parseInt(formData.age) : undefined,
        breed: formData.breed || 'Mixed'
      };

      // Remove empty optional fields
      Object.keys(petData).forEach(key => {
        if (petData[key] === '' || petData[key] === undefined) {
          delete petData[key];
        }
      });

      const response = await petAPI.create(petData);
      toast.success(`${formData.name} has been added to the shelter! 🐾`);
      navigate('/pets');
    } catch (err) {
      console.error('Error creating pet:', err);
      if (err.response?.data?.details) {
        // Show validation errors
        err.response.data.details.forEach(error => {
          toast.error(error);
        });
      } else {
        toast.error(err.userMessage || 'Failed to add pet');
      }
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="pet-form-page">
      <div className="container">
        <div className="form-header">
          <h1>🐾 Add New Pet</h1>
          <p>Help a new friend find their forever home</p>
        </div>

        <form onSubmit={handleSubmit} className="pet-form">
          <div className="form-section">
            <h3>Basic Information</h3>
            
            <div className="form-row">
              <div className="form-group">
                <label htmlFor="name" className="required">Pet Name</label>
                <input
                  type="text"
                  id="name"
                  name="name"
                  value={formData.name}
                  onChange={handleChange}
                  placeholder="Enter pet's name"
                  required
                  maxLength="50"
                />
              </div>

              <div className="form-group">
                <label htmlFor="species" className="required">Species</label>
                <select
                  id="species"
                  name="species"
                  value={formData.species}
                  onChange={handleChange}
                  required
                >
                  <option value="">Select species</option>
                  <option value="Dog">Dog</option>
                  <option value="Cat">Cat</option>
                  <option value="Bird">Bird</option>
                  <option value="Rabbit">Rabbit</option>
                  <option value="Hamster">Hamster</option>
                  <option value="Fish">Fish</option>
                  <option value="Other">Other</option>
                </select>
              </div>
            </div>

            <div className="form-row">
              <div className="form-group">
                <label htmlFor="breed">Breed</label>
                <input
                  type="text"
                  id="breed"
                  name="breed"
                  value={formData.breed}
                  onChange={handleChange}
                  placeholder="Enter breed (optional)"
                  maxLength="50"
                />
                <small>Leave empty for "Mixed"</small>
              </div>

              <div className="form-group">
                <label htmlFor="age">Age (years)</label>
                <input
                  type="number"
                  id="age"
                  name="age"
                  value={formData.age}
                  onChange={handleChange}
                  placeholder="Enter age"
                  min="0"
                  max="30"
                />
              </div>
            </div>
          </div>

          <div className="form-section">
            <h3>Description & Photo</h3>
            
            <div className="form-group">
              <label htmlFor="description">Description</label>
              <textarea
                id="description"
                name="description"
                value={formData.description}
                onChange={handleChange}
                placeholder="Tell us about this pet's personality, habits, and any special needs..."
                rows="4"
                maxLength="500"
              />
              <small>{formData.description.length}/500 characters</small>
            </div>

            <div className="form-group">
              <label htmlFor="imageUrl">Photo URL</label>
              <input
                type="url"
                id="imageUrl"
                name="imageUrl"
                value={formData.imageUrl}
                onChange={handleChange}
                placeholder="https://example.com/pet-photo.jpg"
              />
              <small>Provide a link to the pet's photo</small>
            </div>
          </div>

          <div className="form-section">
            <h3>Medical Information</h3>
            
            <div className="form-row">
              <div className="form-group checkbox-group">
                <label htmlFor="isVaccinated" className="checkbox-label">
                  <input
                    type="checkbox"
                    id="isVaccinated"
                    name="isVaccinated"
                    checked={formData.isVaccinated}
                    onChange={handleChange}
                  />
                  <span className="checkmark"></span>
                  Vaccinated
                </label>
              </div>

              <div className="form-group checkbox-group">
                <label htmlFor="isNeutered" className="checkbox-label">
                  <input
                    type="checkbox"
                    id="isNeutered"
                    name="isNeutered"
                    checked={formData.isNeutered}
                    onChange={handleChange}
                  />
                  <span className="checkmark"></span>
                  Spayed/Neutered
                </label>
              </div>
            </div>

            <div className="form-group">
              <label htmlFor="medicalNotes">Medical Notes</label>
              <textarea
                id="medicalNotes"
                name="medicalNotes"
                value={formData.medicalNotes}
                onChange={handleChange}
                placeholder="Any medical conditions, medications, or special care instructions..."
                rows="3"
                maxLength="300"
              />
              <small>{formData.medicalNotes.length}/300 characters</small>
            </div>
          </div>

          <div className="form-actions">
            <button
              type="button"
              onClick={() => navigate('/pets')}
              className="cancel-button"
              disabled={loading}
            >
              Cancel
            </button>
            <button
              type="submit"
              className="submit-button"
              disabled={loading}
            >
              {loading ? (
                <>
                  <div className="spinner small"></div>
                  Adding Pet...
                </>
              ) : (
                'Add Pet to Shelter'
              )}
            </button>
          </div>
        </form>
      </div>
    </div>
  );
};

export default AddPet;