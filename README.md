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

### Using Kubernetes ☸️

1. **Deploy to Kubernetes:**
   ```bash
   ./scripts/deploy-k8s.sh
   ```

2. **Access the application:**
   ```bash
   # Get service URLs
   kubectl get services -n pet-shelter
   
   # Port forward if needed
   kubectl port-forward service/frontend-service 3000:80 -n pet-shelter
   ```

> **Note:** This branch adds Kubernetes orchestration to the containerized application. For Helm package management, see the `helm` branch.

## 🌍 Branch Strategy

This repository uses a progressive learning approach with different branches:

- **`main`** - Basic MERN stack
- **`dockerized`** - Adds Docker containerization
- **`kubernetes`** - Adds Kubernetes orchestration (you are here)
- **`helm`** - Adds Helm package management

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

## ☸️ Kubernetes Features

This branch adds Kubernetes orchestration:

- **Deployments:** Scalable pods for each service
- **Services:** Internal and external service exposure
- **ConfigMaps:** Environment-specific configuration
- **Secrets:** Secure storage of database credentials
- **Persistent Volumes:** Data persistence for MongoDB
- **Health Checks:** Readiness and liveness probes
- **Namespaces:** Resource organization and isolation

### 🚀 Quick Start with Minikube

1. **Setup Minikube:**
   ```bash
   ./scripts/setup-minikube.sh
   ```

2. **Deploy the application:**
   ```bash
   ./scripts/deploy-k8s.sh
   ```

3. **Test the deployment:**
   ```bash
   ./scripts/test-deployment.sh
   ```

4. **Get access URLs:**
   ```bash
   ./scripts/minikube-access.sh
   ```

### 🌐 Access Methods

#### Option 1: NodePort Access (Minikube)
```bash
# Frontend
http://$(minikube ip):30080

# Backend API
http://$(minikube ip):30500
```

#### Option 2: Ingress Access
```bash
# Add to /etc/hosts
echo "$(minikube ip) pet-shelter.local" | sudo tee -a /etc/hosts

# Access via domain
http://pet-shelter.local
```

#### Option 3: Port Forwarding
```bash
# Frontend (terminal 1)
kubectl port-forward service/frontend-service 3000:80 -n pet-shelter

# Backend (terminal 2)
kubectl port-forward service/backend-service 5500:5500 -n pet-shelter

# Access via localhost
http://localhost:3000  # Frontend
http://localhost:5500  # Backend API
```

### 🔧 Troubleshooting

#### Frontend Can't Connect to Backend

**Problem:** Frontend shows network errors when trying to fetch data.

**Solutions:**

1. **Check service status:**
   ```bash
   kubectl get pods -n pet-shelter
   kubectl get services -n pet-shelter
   ```

2. **Verify backend health:**
   ```bash
   # Direct API test
   curl http://$(minikube ip):30500/health
   
   # Via frontend proxy
   curl http://$(minikube ip):30080/api/health
   ```

3. **Check logs:**
   ```bash
   # Backend logs
   kubectl logs -l app=pet-shelter,component=backend -n pet-shelter --tail=50
   
   # Frontend logs
   kubectl logs -l app=pet-shelter,component=frontend -n pet-shelter --tail=50
   ```

4. **Test internal connectivity:**
   ```bash
   # Get backend pod name
   BACKEND_POD=$(kubectl get pods -l app=pet-shelter,component=backend -n pet-shelter -o jsonpath='{.items[0].metadata.name}')
   
   # Test from inside the cluster
   kubectl exec -n pet-shelter $BACKEND_POD -- curl -s http://localhost:5500/health
   ```

#### MongoDB Connection Issues

**Problem:** Backend can't connect to MongoDB.

**Solutions:**

1. **Check MongoDB status:**
   ```bash
   kubectl get pods -l app=pet-shelter,component=database -n pet-shelter
   kubectl describe pods -l app=pet-shelter,component=database -n pet-shelter
   ```

2. **Check MongoDB logs:**
   ```bash
   kubectl logs -l app=pet-shelter,component=database -n pet-shelter --tail=100
   ```

3. **Test MongoDB connectivity:**
   ```bash
   MONGODB_POD=$(kubectl get pods -l app=pet-shelter,component=database -n pet-shelter -o jsonpath='{.items[0].metadata.name}')
   kubectl exec -n pet-shelter $MONGODB_POD -- mongosh --eval "db.runCommand('ping')"
   ```

4. **Check secrets and config:**
   ```bash
   kubectl get configmap pet-shelter-config -n pet-shelter -o yaml
   kubectl get secret pet-shelter-secrets -n pet-shelter -o yaml
   ```

#### Pod Startup Issues

**Problem:** Pods are not starting or are in CrashLoopBackOff.

**Solutions:**

1. **Check pod events:**
   ```bash
   kubectl describe pods -n pet-shelter
   ```

2. **Check resource limits:**
   ```bash
   kubectl top pods -n pet-shelter
   kubectl get nodes
   ```

3. **Restart deployment:**
   ```bash
   kubectl rollout restart deployment/backend-deployment -n pet-shelter
   kubectl rollout restart deployment/frontend-deployment -n pet-shelter
   ```

#### Ingress Not Working

**Problem:** Ingress domain doesn't resolve or return 404.

**Solutions:**

1. **Check ingress controller:**
   ```bash
   kubectl get pods -n ingress-nginx
   kubectl get ingress -n pet-shelter
   ```

2. **Enable ingress addon (Minikube):**
   ```bash
   minikube addons enable ingress
   ```

3. **Update /etc/hosts:**
   ```bash
   echo "$(minikube ip) pet-shelter.local" | sudo tee -a /etc/hosts
   ```

4. **Test ingress paths:**
   ```bash
   curl -H "Host: pet-shelter.local" http://$(minikube ip)/
   curl -H "Host: pet-shelter.local" http://$(minikube ip)/api/health
   ```

### 🧹 Cleanup

To completely remove the deployment:

```bash
# Delete namespace (removes everything)
kubectl delete namespace pet-shelter

# Or delete individual resources
kubectl delete -f k8s/
```

## 🐳 Next Steps

Ready to learn advanced package management?

1. **Helm**: Switch to `helm` branch to learn package management
   ```bash
   git checkout helm
   ```

2. **Back to Docker**: Return to containerized version
   ```bash
   git checkout dockerized
   ```

3. **Back to Basics**: Return to basic MERN stack
   ```bash
   git checkout main
   ```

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
10. **Environment Management:** Configuration for different deployment scenarios

> **Advanced Topics:** Helm package management and advanced Kubernetes features are covered in the `helm` branch.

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