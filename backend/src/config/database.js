/**
 * MongoDB Database Configuration
 * Supports different environments: local, docker-compose, kubernetes
 */

const mongoose = require('mongoose');

const connectDB = async () => {
  try {
    // Get MongoDB URI from environment variables
    // Priority: MONGODB_URI > constructed URI from components
    let mongoURI = process.env.MONGODB_URI;
    let connectionOptions = {
      useNewUrlParser: true,
      useUnifiedTopology: true,
    };
    
    // If no direct URI provided, construct from components (useful for Kubernetes)
    if (!mongoURI) {
      const username = process.env.MONGODB_USERNAME;
      const password = process.env.MONGODB_PASSWORD;
      const host = process.env.MONGODB_HOST || 'localhost';
      const port = process.env.MONGODB_PORT || '27017';
      const database = process.env.MONGODB_DATABASE || 'petshelter';
      
      if (username && password) {
        // For root users (like admin), authenticate against admin database
        if (username === 'admin') {
          mongoURI = `mongodb://${username}:${password}@${host}:${port}/${database}`;
          connectionOptions.authSource = 'admin';
        } else {
          mongoURI = `mongodb://${username}:${password}@${host}:${port}/${database}`;
        }
      } else {
        mongoURI = `mongodb://${host}:${port}/${database}`;
      }
    }
    
    console.log(`🔌 Connecting to MongoDB...`);
    console.log(`📍 Host: ${mongoURI.replace(/\/\/.*@/, '//***:***@')}`); // Hide credentials in logs
    
    const conn = await mongoose.connect(mongoURI, connectionOptions);
    
    console.log(`✅ MongoDB Connected: ${conn.connection.host}`);
    
    // Handle connection events
    mongoose.connection.on('error', (err) => {
      console.error('❌ MongoDB connection error:', err);
    });
    
    mongoose.connection.on('disconnected', () => {
      console.log('📴 MongoDB disconnected');
    });
    
    // Graceful shutdown
    process.on('SIGINT', async () => {
      await mongoose.connection.close();
      console.log('🔌 MongoDB connection closed through app termination');
      process.exit(0);
    });
    
  } catch (error) {
    console.error('❌ Database connection failed:', error.message);
    
    // In development, exit on connection failure
    if (process.env.NODE_ENV === 'development') {
      process.exit(1);
    }
    
    // In production, retry connection after delay
    console.log('🔄 Retrying database connection in 5 seconds...');
    setTimeout(connectDB, 5000);
  }
};

module.exports = connectDB;