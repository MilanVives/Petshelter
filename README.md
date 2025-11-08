# Pet Shelter MERN Stack Application

**Author:** Milan Dima (milan.dima@vives.be)  
**License:** Creative Commons BY 4.0  
**Purpose:** Educational project for Vives University College Computer Science students

## 📖 Overview

This is a simple 3-tier MERN stack application for managing a pet shelter. The application demonstrates basic CRUD operations and is designed to teach containerization with Docker and orchestration with Kubernetes.

### 🏗️ Architecture

- **Frontend (Tier 1):** React.js application for the user interface
- **Backend (Tier 2):** Node.js/Express API server with CRUD endpoints
- **Database (Tier 3):** MongoDB for data persistence

### 🐾 Features

- View all pets in the shelter
- Add new pets with basic information and pictures
- Edit existing pet information
- Remove pets from the shelter
- Simple, clean user interface

## 🚀 Getting Started

### Prerequisites

- Node.js (v14 or higher)
- npm or yarn
- MongoDB (local installation or MongoDB Atlas)
- Docker (for containerization)
- Kubernetes (for orchestration)

### 📁 Project Structure

```
pet-shelter-app/
├── backend/                 # Node.js/Express API
│   ├── src/
│   │   ├── models/         # MongoDB models
│   │   ├── routes/         # API routes
│   │   └── config/         # Database configuration
│   ├── package.json
│   └── Dockerfile
├── frontend/               # React.js application
│   ├── src/
│   │   ├── components/     # React components
│   │   ├── services/       # API calls
│   │   └── styles/         # CSS styles
│   ├── package.json
│   └── Dockerfile
├── docker/                 # Docker configuration
│   └── docker-compose.yml
└── k8s/                   # Kubernetes manifests
    ├── backend-deployment.yaml
    ├── frontend-deployment.yaml
    ├── mongodb-deployment.yaml
    └── secrets.yaml
```

## 🏃‍♂️ Running the Application

### Local Development

1. **Start MongoDB:**
   ```bash
   # If using local MongoDB
   mongod
   
   # Or use MongoDB Atlas (update connection string in backend/.env)
   ```

2. **Backend Setup:**
   ```bash
   cd backend
   npm install
   npm run dev
   ```

3. **Frontend Setup:**
   ```bash
   cd frontend
   npm install
   npm start
   ```

4. **Access the application:**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:5500

### Using Docker Compose 🐳

1. **Build and run all services:**
   ```bash
   ./scripts/start-docker-compose.sh
   ```

2. **Access the application:**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:5500
   - MongoDB: mongodb://admin:adminpass123@localhost:27017/petshelter

### Using Helm ⎈

1. **Deploy with Helm:**
   ```bash
   ./scripts/deploy-helm.sh
   ```

2. **Access the application:**
   ```bash
   # Get release status
   helm status pet-shelter -n pet-shelter-ns
   
   # Port forward if needed
   kubectl port-forward service/pet-shelter-frontend 3000:80 -n pet-shelter-ns
   ```

> **Note:** This branch adds Helm package management to the Kubernetes orchestration, providing templated deployments and release management.

## 🌍 Branch Strategy

This repository uses a progressive learning approach with different branches:

- **`main`** - Basic MERN stack
- **`dockerized`** - Adds Docker containerization
- **`kubernetes`** - Adds Kubernetes orchestration
- **`helm`** - Adds Helm package management (you are here)

See [BRANCHING_STRATEGY.md](BRANCHING_STRATEGY.md) for detailed information.

## 🌍 Environment Configuration

The application supports environment-based configuration:

### Local Development
- MongoDB: `mongodb://localhost:27017/petshelter`
- Backend: http://localhost:5500
- Frontend: http://localhost:3000

### Docker Compose
- MongoDB: `mongodb://mongodb:27017/petshelter`
- Backend: http://localhost:5500 (mapped from container)
- Frontend: http://localhost:3000 (mapped from container)

### Kubernetes
- MongoDB: Uses ConfigMap and Secrets for connection details
- Services communicate via Kubernetes DNS
- Configurable through environment variables

### Helm
- Values-driven configuration management
- Environment-specific value files
- Template-based resource generation
- Release lifecycle management

## 📊 API Endpoints

### Pets Resource
- `GET /api/pets` - Get all pets
- `GET /api/pets/:id` - Get a specific pet
- `POST /api/pets` - Create a new pet
- `PUT /api/pets/:id` - Update a pet
- `DELETE /api/pets/:id` - Delete a pet

### Pet Model
```json
{
  "_id": "ObjectId",
  "name": "String (required)",
  "species": "String (required)",
  "breed": "String",
  "age": "Number",
  "description": "String",
  "imageUrl": "String",
  "isAdopted": "Boolean (default: false)",
  "createdAt": "Date",
  "updatedAt": "Date"
}
```

## ⎈ Helm Features

This branch adds Helm package management:

- **Chart Templates:** Reusable Kubernetes resource templates
- **Values Management:** Environment-specific configuration
- **Release Management:** Version control for deployments
- **Dependencies:** Chart dependency management
- **Hooks:** Lifecycle management for deployments
- **Testing:** Built-in chart testing capabilities
- **Packaging:** Distributable application packages

## 🐳 Next Steps

Congratulations! You've completed the full learning path:

1. **Review**: Explore all branches to reinforce learning
   ```bash
   git checkout main      # Basic MERN stack
   git checkout dockerized   # + Docker
   git checkout kubernetes   # + Kubernetes
   git checkout helm         # + Helm (current)
   ```

2. **Experiment**: Try customizing the Helm values
3. **Extend**: Add monitoring, logging, or CI/CD
4. **Apply**: Use these patterns in your own projects

## 📚 Learning Objectives

This project teaches:
1. **MERN Stack Development:** Full-stack JavaScript development
2. **RESTful API Design:** Best practices for API endpoints
3. **Component Architecture:** React component organization
4. **State Management:** Frontend state handling
5. **Database Integration:** MongoDB with Mongoose
6. **Docker Containerization:** Creating and managing containers
7. **Container Orchestration:** Docker Compose for multi-container apps
8. **Kubernetes Orchestration:** Pods, Services, ConfigMaps, and Secrets
9. **Cloud-Native Patterns:** Scalability, health checks, and service discovery
10. **Helm Package Management:** Chart templating and release management
11. **Production Deployments:** Enterprise-grade deployment patterns
12. **Environment Management:** Configuration for all deployment scenarios

> **Complete Learning Path:** This branch represents the culmination of the educational journey from basic development to production-ready deployments.

## 🛠️ Development Tips

1. **Environment Variables:** Use `.env` files for local development
2. **API Testing:** Use tools like Postman or curl to test endpoints
3. **Database Management:** Use MongoDB Compass for GUI database management
4. **Debugging:** Check container logs with `docker logs` or `kubectl logs`

## 📝 License

This project is licensed under Creative Commons BY 4.0 - see the [LICENSE](LICENSE) file for details.

## 🤝 Contributing

This is an educational project for Vives University College. Students are encouraged to:
- Experiment with the code
- Add new features
- Improve the user interface
- Optimize Docker and Kubernetes configurations

## 📞 Support

For questions about this educational project, contact:
**Milan Dima** - milan.dima@vives.be