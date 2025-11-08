/**
 * Pet Routes - API Endpoints for Pet Management
 * Educational MERN Stack Project
 */

const express = require('express');
const router = express.Router();

// Import pet controller
const {
  getAllPets,
  getPetById,
  createPet,
  updatePet,
  deletePet,
  getPetStats
} = require('../controllers/petController');

// Pet statistics route (must be before /:id route)
router.get('/stats', getPetStats);

// CRUD Routes for Pets
router.route('/')
  .get(getAllPets)     // GET /api/pets - Get all pets with optional filtering
  .post(createPet);    // POST /api/pets - Create a new pet

router.route('/:id')
  .get(getPetById)     // GET /api/pets/:id - Get a specific pet
  .put(updatePet)      // PUT /api/pets/:id - Update a pet
  .delete(deletePet);  // DELETE /api/pets/:id - Delete a pet

module.exports = router;