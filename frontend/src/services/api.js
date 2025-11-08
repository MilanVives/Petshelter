/**
 * API Service - HTTP client for backend communication
 * Educational MERN Stack Project
 */

import axios from 'axios';

// Base URL configuration for different environments
const getBaseURL = () => {
  // In production, this would be set via environment variables
  if (process.env.NODE_ENV === 'production') {
    return process.env.REACT_APP_API_URL || '/api';
  }
  
  // Development - uses proxy from package.json or direct URL
  return process.env.REACT_APP_API_URL || 'http://localhost:5500/api';
};

// Create axios instance with base configuration
const api = axios.create({
  baseURL: getBaseURL(),
  timeout: 10000,
  headers: {
    'Content-Type': 'application/json',
  },
});

// Request interceptor for logging (development only)
api.interceptors.request.use(
  (config) => {
    if (process.env.NODE_ENV === 'development') {
      console.log(`🚀 API Request: ${config.method?.toUpperCase()} ${config.url}`);
    }
    return config;
  },
  (error) => {
    console.error('❌ API Request Error:', error);
    return Promise.reject(error);
  }
);

// Response interceptor for error handling
api.interceptors.response.use(
  (response) => {
    if (process.env.NODE_ENV === 'development') {
      console.log(`✅ API Response: ${response.status} ${response.config.url}`);
    }
    return response;
  },
  (error) => {
    console.error('❌ API Response Error:', error.response?.data || error.message);
    
    // Handle specific error cases
    if (error.response?.status === 404) {
      error.userMessage = 'Resource not found';
    } else if (error.response?.status === 500) {
      error.userMessage = 'Server error. Please try again later.';
    } else if (error.code === 'ECONNABORTED') {
      error.userMessage = 'Request timeout. Please check your connection.';
    } else if (!error.response) {
      error.userMessage = 'Network error. Please check your connection.';
    } else {
      error.userMessage = error.response?.data?.error || 'An unexpected error occurred';
    }
    
    return Promise.reject(error);
  }
);

// Pet API endpoints
export const petAPI = {
  // Get all pets with optional filters
  getAll: (params = {}) => api.get('/pets', { params }),
  
  // Get pet by ID
  getById: (id) => api.get(`/pets/${id}`),
  
  // Create new pet
  create: (petData) => api.post('/pets', petData),
  
  // Update pet
  update: (id, petData) => api.put(`/pets/${id}`, petData),
  
  // Delete pet
  delete: (id) => api.delete(`/pets/${id}`),
  
  // Get statistics
  getStats: () => api.get('/pets/stats'),
};

// Health check endpoint
export const healthAPI = {
  check: () => api.get('/health', { baseURL: getBaseURL().replace('/api', '') }),
};

export default api;