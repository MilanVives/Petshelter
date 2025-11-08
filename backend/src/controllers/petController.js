/**
 * Pet Controller - Business Logic for Pet Operations
 * Educational MERN Stack Project
 */

const Pet = require('../models/Pet');

/**
 * Get all pets with optional filtering
 * GET /api/pets?species=Dog&isAdopted=false
 */
const getAllPets = async (req, res) => {
  try {
    const { species, isAdopted, page = 1, limit = 10 } = req.query;
    
    // Build filter object
    const filter = {};
    if (species) filter.species = species;
    if (isAdopted !== undefined) filter.isAdopted = isAdopted === 'true';
    
    // Calculate pagination
    const skip = (page - 1) * limit;
    
    // Execute query with pagination
    const pets = await Pet.find(filter)
      .sort({ createdAt: -1 })
      .skip(skip)
      .limit(parseInt(limit));
    
    // Get total count for pagination info
    const total = await Pet.countDocuments(filter);
    
    res.json({
      success: true,
      data: pets,
      pagination: {
        currentPage: parseInt(page),
        totalPages: Math.ceil(total / limit),
        totalPets: total,
        hasNextPage: page * limit < total,
        hasPrevPage: page > 1
      }
    });
  } catch (error) {
    console.error('Error fetching pets:', error);
    res.status(500).json({
      success: false,
      error: 'Failed to fetch pets'
    });
  }
};

/**
 * Get a single pet by ID
 * GET /api/pets/:id
 */
const getPetById = async (req, res) => {
  try {
    const pet = await Pet.findById(req.params.id);
    
    if (!pet) {
      return res.status(404).json({
        success: false,
        error: 'Pet not found'
      });
    }
    
    res.json({
      success: true,
      data: pet
    });
  } catch (error) {
    console.error('Error fetching pet:', error);
    
    // Handle invalid ObjectId
    if (error.name === 'CastError') {
      return res.status(400).json({
        success: false,
        error: 'Invalid pet ID format'
      });
    }
    
    res.status(500).json({
      success: false,
      error: 'Failed to fetch pet'
    });
  }
};

/**
 * Create a new pet
 * POST /api/pets
 */
const createPet = async (req, res) => {
  try {
    const petData = req.body;
    
    // Create new pet instance
    const pet = new Pet(petData);
    
    // Save to database
    const savedPet = await pet.save();
    
    res.status(201).json({
      success: true,
      data: savedPet,
      message: 'Pet created successfully'
    });
  } catch (error) {
    console.error('Error creating pet:', error);
    
    // Handle validation errors
    if (error.name === 'ValidationError') {
      const validationErrors = Object.values(error.errors).map(err => err.message);
      return res.status(400).json({
        success: false,
        error: 'Validation failed',
        details: validationErrors
      });
    }
    
    res.status(500).json({
      success: false,
      error: 'Failed to create pet'
    });
  }
};

/**
 * Update a pet by ID
 * PUT /api/pets/:id
 */
const updatePet = async (req, res) => {
  try {
    const petId = req.params.id;
    const updateData = req.body;
    
    // Find and update pet
    const pet = await Pet.findByIdAndUpdate(
      petId,
      updateData,
      { 
        new: true, // Return updated document
        runValidators: true // Run schema validations
      }
    );
    
    if (!pet) {
      return res.status(404).json({
        success: false,
        error: 'Pet not found'
      });
    }
    
    res.json({
      success: true,
      data: pet,
      message: 'Pet updated successfully'
    });
  } catch (error) {
    console.error('Error updating pet:', error);
    
    // Handle validation errors
    if (error.name === 'ValidationError') {
      const validationErrors = Object.values(error.errors).map(err => err.message);
      return res.status(400).json({
        success: false,
        error: 'Validation failed',
        details: validationErrors
      });
    }
    
    // Handle invalid ObjectId
    if (error.name === 'CastError') {
      return res.status(400).json({
        success: false,
        error: 'Invalid pet ID format'
      });
    }
    
    res.status(500).json({
      success: false,
      error: 'Failed to update pet'
    });
  }
};

/**
 * Delete a pet by ID
 * DELETE /api/pets/:id
 */
const deletePet = async (req, res) => {
  try {
    const pet = await Pet.findByIdAndDelete(req.params.id);
    
    if (!pet) {
      return res.status(404).json({
        success: false,
        error: 'Pet not found'
      });
    }
    
    res.json({
      success: true,
      data: pet,
      message: 'Pet deleted successfully'
    });
  } catch (error) {
    console.error('Error deleting pet:', error);
    
    // Handle invalid ObjectId
    if (error.name === 'CastError') {
      return res.status(400).json({
        success: false,
        error: 'Invalid pet ID format'
      });
    }
    
    res.status(500).json({
      success: false,
      error: 'Failed to delete pet'
    });
  }
};

/**
 * Get shelter statistics
 * GET /api/pets/stats
 */
const getPetStats = async (req, res) => {
  try {
    const totalPets = await Pet.countDocuments();
    const adoptedPets = await Pet.countDocuments({ isAdopted: true });
    const availablePets = await Pet.countDocuments({ isAdopted: false });
    
    // Get pets by species
    const speciesStats = await Pet.aggregate([
      {
        $group: {
          _id: '$species',
          count: { $sum: 1 },
          adopted: {
            $sum: {
              $cond: [{ $eq: ['$isAdopted', true] }, 1, 0]
            }
          }
        }
      },
      {
        $sort: { count: -1 }
      }
    ]);
    
    res.json({
      success: true,
      data: {
        totalPets,
        adoptedPets,
        availablePets,
        adoptionRate: totalPets > 0 ? ((adoptedPets / totalPets) * 100).toFixed(1) : 0,
        speciesBreakdown: speciesStats
      }
    });
  } catch (error) {
    console.error('Error fetching pet statistics:', error);
    res.status(500).json({
      success: false,
      error: 'Failed to fetch statistics'
    });
  }
};

module.exports = {
  getAllPets,
  getPetById,
  createPet,
  updatePet,
  deletePet,
  getPetStats
};