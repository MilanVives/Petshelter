# Development Guide - Pet Shelter MERN App

**Author:** Milan Dima (milan.dima@vives.be)  
**License:** Creative Commons BY 4.0  
**Institution:** Vives University College

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ and npm
- MongoDB (local or Atlas)
- Docker and Docker Compose (for containerization)
- Kubernetes cluster (for orchestration)

### Local Development

1. **Clone and Setup**
   ```bash
   git clone <repository-url>
   cd 3tierapp
   ```

2. **Start MongoDB**
   ```bash
   # macOS with Homebrew
   brew services start mongodb/brew/mongodb-community
   
   # Ubuntu/Debian
   sudo systemctl start mongod
   
   # Docker
   docker run -d -p 27017:27017 --name mongodb mongo:7
   ```

3. **Run the Application**
   ```bash
   # Option 1: Use the convenient script
   ./scripts/start-local.sh
   
   # Option 2: Manual startup
   # Terminal 1 - Backend
   cd backend
   npm install
   npm run dev
   
   # Terminal 2 - Frontend
   cd frontend
   npm install
   npm start
   ```

4. **Access the Application**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:5500
   - Health Check: http://localhost:5500/health

### Docker Compose Development

```bash
# Build and start all services
./scripts/start-docker-compose.sh

# Or manually
cd docker
docker-compose up --build

# Stop services
docker-compose down
```

### Kubernetes Development

```bash
# Deploy to Kubernetes
./scripts/deploy-k8s.sh

# Or manually
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/configmap.yaml
kubectl apply -f k8s/secrets.yaml
kubectl apply -f k8s/mongodb-deployment.yaml
kubectl apply -f k8s/backend-deployment.yaml
kubectl apply -f k8s/frontend-deployment.yaml

# Clean up
kubectl delete namespace pet-shelter
```

## 📁 Project Structure

```
3tierapp/
├── backend/                 # Node.js/Express API
│   ├── src/
│   │   ├── config/         # Database configuration
│   │   ├── controllers/    # Business logic
│   │   ├── models/         # MongoDB schemas
│   │   ├── routes/         # API endpoints
│   │   └── server.js       # Entry point
│   ├── package.json
│   ├── Dockerfile
│   └── .env                # Environment variables
├── frontend/               # React application
│   ├── src/
│   │   ├── components/     # Reusable components
│   │   ├── pages/          # Page components
│   │   ├── services/       # API client
│   │   └── styles/         # CSS files
│   ├── public/
│   ├── package.json
│   └── Dockerfile
├── docker/                 # Docker Compose setup
│   ├── docker-compose.yml
│   └── mongo-init.js       # Database initialization
├── k8s/                    # Kubernetes manifests
│   ├── namespace.yaml
│   ├── configmap.yaml
│   ├── secrets.yaml
│   ├── mongodb-deployment.yaml
│   ├── backend-deployment.yaml
│   ├── frontend-deployment.yaml
│   └── ingress.yaml
├── scripts/                # Deployment scripts
└── README.md
```

## 🔧 Environment Configuration

### Local Development
- Backend: `backend/.env`
- Frontend: Environment variables in `package.json` proxy

### Docker Compose
- Configuration in `docker/docker-compose.yml`
- Environment variables passed to containers

### Kubernetes
- ConfigMap: `k8s/configmap.yaml`
- Secrets: `k8s/secrets.yaml`
- Environment variables injected into pods

## 🛠️ Development Workflow

### Adding New Features

1. **Backend API Endpoint**
   ```bash
   # 1. Create controller function
   backend/src/controllers/petController.js
   
   # 2. Add route
   backend/src/routes/pets.js
   
   # 3. Test endpoint
   curl -X GET http://localhost:5500/api/pets
   ```

2. **Frontend Component**
   ```bash
   # 1. Create component
   frontend/src/components/NewComponent.js
   
   # 2. Add styles
   frontend/src/components/NewComponent.css
   
   # 3. Import and use in pages
   frontend/src/pages/SomePage.js
   ```

3. **Database Schema Changes**
   ```bash
   # Update model
   backend/src/models/Pet.js
   
   # No migrations needed - MongoDB is schema-less
   ```

### Testing the Application

1. **API Testing**
   ```bash
   # Health check
   curl http://localhost:5500/health
   
   # Get all pets
   curl http://localhost:5500/api/pets
   
   # Get statistics
   curl http://localhost:5500/api/pets/stats
   ```

2. **Frontend Testing**
   - Navigate through all pages
   - Test CRUD operations
   - Verify responsive design

### Debugging

1. **Backend Logs**
   ```bash
   # Local development
   npm run dev  # Shows logs in terminal
   
   # Docker
   docker logs pet-shelter-backend
   
   # Kubernetes
   kubectl logs -f deployment/backend-deployment -n pet-shelter
   ```

2. **Frontend Debugging**
   - Use browser DevTools
   - Check Network tab for API calls
   - Use React DevTools extension

3. **Database Debugging**
   ```bash
   # Local MongoDB
   mongosh mongodb://localhost:27017/petshelter
   
   # Docker
   docker exec -it pet-shelter-mongodb mongosh
   
   # Kubernetes
   kubectl exec -it deployment/mongodb-deployment -n pet-shelter -- mongosh
   ```

## 📚 Educational Objectives

### Learning Outcomes

1. **Full-Stack Development**
   - React.js frontend development
   - Node.js/Express.js backend APIs
   - MongoDB database operations
   - RESTful API design

2. **Containerization**
   - Creating Dockerfiles
   - Multi-stage builds
   - Container networking
   - Volume management

3. **Orchestration**
   - Docker Compose for local development
   - Kubernetes deployments
   - ConfigMaps and Secrets
   - Service discovery

4. **DevOps Practices**
   - Environment management
   - Health checks
   - Scaling applications
   - Monitoring and logging

### Key Concepts Demonstrated

- **Separation of Concerns**: Each tier has distinct responsibilities
- **Configuration Management**: Different configs for different environments
- **Health Monitoring**: Readiness and liveness probes
- **Data Persistence**: Volumes and persistent storage
- **Service Communication**: API calls and internal networking
- **Scalability**: Horizontal scaling with multiple replicas

## 🔍 Troubleshooting

### Common Issues

1. **MongoDB Connection Failed**
   ```bash
   # Check if MongoDB is running
   mongosh mongodb://localhost:27017
   
   # Check Docker container
   docker ps | grep mongodb
   
   # Check Kubernetes pod
   kubectl get pods -n pet-shelter
   ```

2. **Frontend Can't Connect to Backend**
   ```bash
   # Check backend is running
   curl http://localhost:5500/health
   
   # Check CORS configuration
   # Verify FRONTEND_URL in backend environment
   ```

3. **Docker Build Issues**
   ```bash
   # Clear Docker cache
   docker system prune -a
   
   # Rebuild without cache
   docker-compose build --no-cache
   ```

4. **Kubernetes Pod Not Starting**
   ```bash
   # Check pod status
   kubectl describe pod <pod-name> -n pet-shelter
   
   # Check logs
   kubectl logs <pod-name> -n pet-shelter
   
   # Check resources
   kubectl top pods -n pet-shelter
   ```

### Performance Tips

1. **Development**
   - Use `npm run dev` for auto-reload
   - Keep browser DevTools open
   - Use React DevTools for component debugging

2. **Docker**
   - Use multi-stage builds to reduce image size
   - Implement proper health checks
   - Use .dockerignore to exclude unnecessary files

3. **Kubernetes**
   - Set appropriate resource requests and limits
   - Use horizontal pod autoscaling
   - Implement proper monitoring

## 🤝 Contributing

This is an educational project for Vives University College students. Contributions and improvements are welcome:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

### Coding Standards

- Use consistent indentation (2 spaces)
- Write meaningful commit messages
- Add comments for complex logic
- Follow React/Node.js best practices
- Update documentation for new features

## 📞 Support

For questions about this educational project:
- **Instructor**: Milan Dima (milan.dima@vives.be)
- **Institution**: Vives University College
- **Course**: Computer Science - Web Development & DevOps