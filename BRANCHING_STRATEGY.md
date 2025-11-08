# Git Branching Strategy - Pet Shelter MERN App

**Author:** Milan Dima (milan.dima@vives.be)  
**License:** Creative Commons BY 4.0  
**Institution:** Vives University College

## 🌳 Educational Branching Strategy

This repository uses a progressive branching strategy to teach students different deployment methodologies step by step. Each branch builds upon the previous one, demonstrating the evolution from simple local development to enterprise-grade orchestration.

## 📚 Branch Overview

### `main` (Basic MERN Stack)
**Learning Focus:** Full-stack development fundamentals
- Complete MERN stack application
- Local development setup
- Basic environment configuration
- Git fundamentals and project structure

**What's Included:**
- ✅ React.js frontend
- ✅ Node.js/Express.js backend
- ✅ MongoDB integration
- ✅ Environment variables
- ✅ Basic documentation
- ❌ No containerization
- ❌ No orchestration

**Target Audience:** Students new to full-stack development

---

### `dockerized` (Containerization)
**Learning Focus:** Docker containerization concepts
- Docker fundamentals
- Multi-stage builds
- Container networking
- Volume management
- Docker Compose orchestration

**What's Added:**
- ✅ Dockerfiles for frontend and backend
- ✅ Docker Compose configuration
- ✅ Container health checks
- ✅ Volume persistence
- ✅ Service networking
- ✅ Environment-specific configurations

**Prerequisites:** Understanding of `main` branch concepts

---

### `kubernetes` (Basic Orchestration)
**Learning Focus:** Kubernetes fundamentals
- Pod, Service, and Deployment concepts
- ConfigMaps and Secrets
- Basic networking
- Storage management
- Scaling applications

**What's Added:**
- ✅ Kubernetes manifests
- ✅ Namespace organization
- ✅ ConfigMap and Secret management
- ✅ Service discovery
- ✅ Basic ingress configuration
- ✅ Deployment automation scripts

**Prerequisites:** Understanding of `dockerized` branch concepts

---

### `helm` (Advanced Orchestration)
**Learning Focus:** Helm package management
- Helm charts and templates
- Values and configuration management
- Release management
- Chart dependencies
- Production-ready configurations

**What's Added:**
- ✅ Helm chart structure
- ✅ Templated configurations
- ✅ Multiple environment support
- ✅ Chart dependencies
- ✅ Production optimizations
- ✅ Advanced monitoring setup

**Prerequisites:** Understanding of `kubernetes` branch concepts

## 🎓 Progressive Learning Path

### Phase 1: Foundation (`main`)
```bash
git checkout main
./scripts/start-local.sh
```

**Learning Objectives:**
- Understand MERN stack architecture
- Learn component interaction
- Master local development workflow
- Practice Git basics

**Skills Gained:**
- React.js development
- Express.js API creation
- MongoDB operations
- Environment management

---

### Phase 2: Containerization (`dockerized`)
```bash
git checkout dockerized
./scripts/start-docker-compose.sh
```

**Learning Objectives:**
- Understand containerization benefits
- Learn Docker concepts and commands
- Master multi-container applications
- Practice container networking

**Skills Gained:**
- Writing Dockerfiles
- Docker Compose orchestration
- Container debugging
- Volume management

---

### Phase 3: Orchestration (`kubernetes`)
```bash
git checkout kubernetes
./scripts/deploy-k8s.sh
```

**Learning Objectives:**
- Understand Kubernetes architecture
- Learn pod and service concepts
- Master configuration management
- Practice scaling applications

**Skills Gained:**
- Writing Kubernetes manifests
- Using kubectl effectively
- Managing secrets and configs
- Understanding service mesh basics

---

### Phase 4: Package Management (`helm`)
```bash
git checkout helm
./scripts/deploy-helm.sh
```

**Learning Objectives:**
- Understand Helm's role in K8s
- Learn chart templating
- Master release management
- Practice production deployments

**Skills Gained:**
- Creating Helm charts
- Template programming
- Release lifecycle management
- Production-ready configurations

## 🔄 Branch Relationship

```
main (Basic MERN)
├── dockerized (+ Docker)
    ├── kubernetes (+ K8s)
        └── helm (+ Helm)
```

Each branch includes everything from its parent branch plus additional deployment capabilities.

## 📋 Switching Between Branches

### Start Fresh
```bash
# Clean any existing containers/deployments
docker-compose down -v  # if on dockerized branch
kubectl delete namespace pet-shelter  # if on kubernetes/helm branch

# Switch to desired branch
git checkout <branch-name>

# Follow branch-specific instructions
```

### Compare Branches
```bash
# See what's different between branches
git diff main..dockerized
git diff dockerized..kubernetes
git diff kubernetes..helm

# See file changes between branches
git diff --name-only main..dockerized
```

## 🛠️ Development Workflow

### Working on Features
```bash
# Create feature branch from appropriate base
git checkout main  # or dockerized/kubernetes/helm
git checkout -b feature/new-pet-categories

# Make changes and test
# Commit changes
git commit -m "Add pet categories feature"

# Merge back to base branch
git checkout main
git merge feature/new-pet-categories
```

### Propagating Changes
When making changes to core functionality:

1. **Start in `main`** - Make fundamental changes
2. **Merge up** - Propagate changes to other branches
   ```bash
   git checkout dockerized
   git merge main
   
   git checkout kubernetes
   git merge dockerized
   
   git checkout helm
   git merge kubernetes
   ```

## 📚 Educational Benefits

### For Instructors
- **Structured Learning Path**: Clear progression from basic to advanced
- **Focused Lessons**: Each branch targets specific learning objectives
- **Easy Comparison**: Students can see exactly what each technology adds
- **Flexible Teaching**: Can focus on specific deployment methods

### For Students
- **Incremental Complexity**: Build knowledge step by step
- **Clear Progression**: Understand why each technology is needed
- **Hands-on Practice**: Actually implement each deployment method
- **Real-world Skills**: Learn industry-standard tools and practices

## 🔧 Branch Maintenance

### Regular Tasks
- Keep all branches up-to-date with security patches
- Ensure documentation is synchronized
- Test all deployment methods regularly
- Update dependencies across branches

### Version Tagging
```bash
# Tag stable versions
git tag -a v1.0.0-main -m "Stable MERN stack version"
git tag -a v1.0.0-dockerized -m "Stable Docker version"
git tag -a v1.0.0-kubernetes -m "Stable Kubernetes version"
git tag -a v1.0.0-helm -m "Stable Helm version"
```

## 🎯 Assignment Ideas

### Individual Assignments
1. **Branch Comparison Report**: Document differences between branches
2. **Deployment Analysis**: Compare performance across deployment methods
3. **Feature Implementation**: Add a feature and propagate through branches
4. **Troubleshooting Exercise**: Fix issues in each deployment method

### Group Projects
1. **Migration Project**: Migrate application between deployment methods
2. **Performance Testing**: Benchmark different deployment approaches
3. **Production Setup**: Create production-ready configuration
4. **CI/CD Pipeline**: Automate deployments across branches

## 📞 Support

For branch-specific questions:
- **Instructor**: Milan Dima (milan.dima@vives.be)
- **Institution**: Vives University College
- **Course**: Computer Science - Web Development & DevOps

Remember: Each branch builds upon the previous one, so master the fundamentals before moving to advanced topics! 🚀