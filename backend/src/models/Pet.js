/**
 * Pet Model - MongoDB Schema
 * Educational MERN Stack Project
 */

const mongoose = require('mongoose');

const petSchema = new mongoose.Schema({
  name: {
    type: String,
    required: [true, 'Pet name is required'],
    trim: true,
    maxlength: [50, 'Pet name cannot exceed 50 characters']
  },
  
  species: {
    type: String,
    required: [true, 'Species is required'],
    enum: {
      values: ['Dog', 'Cat', 'Bird', 'Rabbit', 'Hamster', 'Fish', 'Other'],
      message: 'Species must be one of: Dog, Cat, Bird, Rabbit, Hamster, Fish, Other'
    }
  },
  
  breed: {
    type: String,
    trim: true,
    maxlength: [50, 'Breed cannot exceed 50 characters'],
    default: 'Mixed'
  },
  
  age: {
    type: Number,
    min: [0, 'Age cannot be negative'],
    max: [30, 'Age cannot exceed 30 years']
  },
  
  description: {
    type: String,
    trim: true,
    maxlength: [500, 'Description cannot exceed 500 characters']
  },
  
  imageUrl: {
    type: String,
    trim: true,
    default: 'https://via.placeholder.com/300x200?text=Pet+Photo'
  },
  
  isAdopted: {
    type: Boolean,
    default: false
  },
  
  adoptionDate: {
    type: Date,
    default: null
  },
  
  shelter: {
    type: String,
    default: 'Vives Pet Shelter',
    trim: true
  },
  
  medicalNotes: {
    type: String,
    trim: true,
    maxlength: [300, 'Medical notes cannot exceed 300 characters']
  },
  
  isVaccinated: {
    type: Boolean,
    default: false
  },
  
  isNeutered: {
    type: Boolean,
    default: false
  }
}, {
  timestamps: true, // Adds createdAt and updatedAt fields
  toJSON: { virtuals: true },
  toObject: { virtuals: true }
});

// Virtual field for pet age category
petSchema.virtual('ageCategory').get(function() {
  if (!this.age) return 'Unknown';
  if (this.age < 1) return 'Puppy/Kitten';
  if (this.age < 3) return 'Young';
  if (this.age < 8) return 'Adult';
  return 'Senior';
});

// Virtual field for days in shelter
petSchema.virtual('daysInShelter').get(function() {
  if (this.isAdopted && this.adoptionDate) {
    return Math.floor((this.adoptionDate - this.createdAt) / (1000 * 60 * 60 * 24));
  }
  return Math.floor((new Date() - this.createdAt) / (1000 * 60 * 60 * 24));
});

// Index for better query performance
petSchema.index({ species: 1, isAdopted: 1 });
petSchema.index({ createdAt: -1 });

// Pre-save middleware to update adoptionDate
petSchema.pre('save', function(next) {
  if (this.isModified('isAdopted') && this.isAdopted && !this.adoptionDate) {
    this.adoptionDate = new Date();
  }
  if (this.isModified('isAdopted') && !this.isAdopted) {
    this.adoptionDate = null;
  }
  next();
});

// Static method to find available pets
petSchema.statics.findAvailable = function() {
  return this.find({ isAdopted: false }).sort({ createdAt: -1 });
};

// Static method to find pets by species
petSchema.statics.findBySpecies = function(species) {
  return this.find({ species: species }).sort({ createdAt: -1 });
};

// Instance method to adopt pet
petSchema.methods.adopt = function() {
  this.isAdopted = true;
  this.adoptionDate = new Date();
  return this.save();
};

// Instance method to return pet to shelter
petSchema.methods.returnToShelter = function() {
  this.isAdopted = false;
  this.adoptionDate = null;
  return this.save();
};

module.exports = mongoose.model('Pet', petSchema);