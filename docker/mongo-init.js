// MongoDB Initialization Script
// Educational MERN Stack Project

// Switch to the pet shelter database
db = db.getSiblingDB('petshelter');

// Create sample pets for demonstration
db.pets.insertMany([
  {
    name: "Buddy",
    species: "Dog",
    breed: "Golden Retriever",
    age: 3,
    description: "Friendly and energetic dog who loves playing fetch and going for walks. Great with children and other pets.",
    imageUrl: "https://images.unsplash.com/photo-1552053831-71594a27632d?w=400",
    isAdopted: false,
    isVaccinated: true,
    isNeutered: true,
    shelter: "Vives Pet Shelter",
    medicalNotes: "Up to date on all vaccinations",
    createdAt: new Date(),
    updatedAt: new Date()
  },
  {
    name: "Whiskers",
    species: "Cat",
    breed: "Persian",
    age: 2,
    description: "Calm and affectionate cat who enjoys quiet environments and gentle pets. Perfect lap cat for cozy evenings.",
    imageUrl: "https://images.unsplash.com/photo-1574231164645-d6f0e8553590?w=400",
    isAdopted: false,
    isVaccinated: true,
    isNeutered: false,
    shelter: "Vives Pet Shelter",
    medicalNotes: "Scheduled for spaying next month",
    createdAt: new Date(),
    updatedAt: new Date()
  },
  {
    name: "Charlie",
    species: "Dog",
    breed: "Beagle",
    age: 5,
    description: "Sweet senior dog looking for a quiet home. Loves gentle walks and spending time with humans.",
    imageUrl: "https://images.unsplash.com/photo-1551717743-49959800b1f6?w=400",
    isAdopted: true,
    adoptionDate: new Date(Date.now() - 7 * 24 * 60 * 60 * 1000), // 7 days ago
    isVaccinated: true,
    isNeutered: true,
    shelter: "Vives Pet Shelter",
    medicalNotes: "Senior dog, requires daily medication for arthritis",
    createdAt: new Date(Date.now() - 30 * 24 * 60 * 60 * 1000), // 30 days ago
    updatedAt: new Date()
  },
  {
    name: "Luna",
    species: "Cat",
    breed: "Mixed",
    age: 1,
    description: "Playful kitten with lots of energy. Loves toys, climbing, and exploring. Would do well with another young cat.",
    imageUrl: "https://images.unsplash.com/photo-1573865526739-10659fec78a5?w=400",
    isAdopted: false,
    isVaccinated: true,
    isNeutered: false,
    shelter: "Vives Pet Shelter",
    medicalNotes: "Too young for spaying, will need procedure at 6 months",
    createdAt: new Date(),
    updatedAt: new Date()
  },
  {
    name: "Tweety",
    species: "Bird",
    breed: "Canary",
    age: 2,
    description: "Beautiful singing canary who brings joy with melodious songs. Easy to care for and very social.",
    imageUrl: "https://images.unsplash.com/photo-1452570053594-1b985d6ea890?w=400",
    isAdopted: false,
    isVaccinated: false,
    isNeutered: false,
    shelter: "Vives Pet Shelter",
    medicalNotes: "Healthy bird, regular vet checkups recommended",
    createdAt: new Date(),
    updatedAt: new Date()
  }
]);

print('Sample pets data inserted successfully!');
print('Total pets in database:', db.pets.countDocuments());