/**
 * Pet Shelter Backend Server
 * Educational MERN Stack Project
 * 
 * Author: Milan Dima <milan.dima@vives.be>
 * License: Creative Commons BY 4.0
 */

const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
require('dotenv').config();

const connectDB = require('./config/database');
const petRoutes = require('./routes/pets');

// Create Express application
const app = express();

// Environment variables with defaults
const PORT = process.env.PORT || 5500;
const NODE_ENV = process.env.NODE_ENV || 'development';
const FRONTEND_URL = process.env.FRONTEND_URL || 'http://localhost:3000';

// Security middleware
app.use(helmet());

// CORS configuration
app.use(cors({
  origin: [FRONTEND_URL, 'http://localhost:3000'],
  credentials: true
}));

// Body parsing middleware
app.use(express.json({ limit: '10mb' }));
app.use(express.urlencoded({ extended: true, limit: '10mb' }));

// Connect to MongoDB
connectDB();

// Health check endpoint
app.get('/health', (req, res) => {
  res.status(200).json({
    status: 'OK',
    environment: NODE_ENV,
    timestamp: new Date().toISOString(),
    uptime: process.uptime()
  });
});

// API routes
app.use('/api/pets', petRoutes);

// Root endpoint
app.get('/', (req, res) => {
  res.json({
    message: 'Pet Shelter API - Educational MERN Stack Project',
    author: 'Milan Dima <milan.dima@vives.be>',
    license: 'Creative Commons BY 4.0',
    version: '1.0.0',
    endpoints: {
      health: '/health',
      pets: '/api/pets'
    }
  });
});

// 404 handler
app.use('*', (req, res) => {
  res.status(404).json({
    error: 'Route not found',
    path: req.originalUrl,
    method: req.method
  });
});

// Global error handler
app.use((err, req, res, next) => {
  console.error(err.stack);
  
  res.status(err.status || 500).json({
    error: NODE_ENV === 'development' ? err.message : 'Internal server error',
    ...(NODE_ENV === 'development' && { stack: err.stack })
  });
});

// Start server
app.listen(PORT, '0.0.0.0', () => {
  console.log(`🐾 Pet Shelter API server running on port ${PORT}`);
  console.log(`📊 Environment: ${NODE_ENV}`);
  console.log(`🌐 Frontend URL: ${FRONTEND_URL}`);
  console.log(`📚 Educational project by Milan Dima - Vives University College`);
});