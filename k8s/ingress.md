# Kubernetes Ingress Configuration Explained

**Educational MERN Stack Project**  
**Author:** Milan Dima <milan.dima@vives.be>  
**License:** Creative Commons BY 4.0

## What is Kubernetes Ingress?

An **Ingress** in Kubernetes is an API object that manages external access to services within a cluster. Think of it as a traffic controller that sits at the edge of your cluster and decides how incoming HTTP/HTTPS requests should be routed to your internal services.

## What Our Ingress Does

Our `ingress.yaml` file configures a single entry point for our Pet Shelter application that routes traffic to both the frontend and backend services based on the URL path.

## Breaking Down the Configuration

### Basic Metadata
```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: pet-shelter-ingress
  namespace: pet-shelter
```

- **apiVersion**: Specifies the Kubernetes API version for Ingress resources
- **kind**: Declares this as an Ingress resource
- **name**: The name of our Ingress resource
- **namespace**: Places this Ingress in the `pet-shelter` namespace

### Annotations - Special Instructions
```yaml
annotations:
  nginx.ingress.kubernetes.io/rewrite-target: /
  nginx.ingress.kubernetes.io/ssl-redirect: "false"
  kubernetes.io/ingress.class: "nginx"
```

**What each annotation does:**

1. **`rewrite-target: /`**: When a request comes in with a path like `/api/pets`, this rewrites it to `/pets` before forwarding to the backend service. This is useful when your services expect clean paths without prefixes.

2. **`ssl-redirect: "false"`**: Disables automatic HTTP to HTTPS redirection. For our educational setup, we're keeping things simple with HTTP only.

3. **`ingress.class: "nginx"`**: Tells Kubernetes to use the NGINX Ingress Controller to handle this Ingress. NGINX is one of the most popular Ingress controllers.

### Routing Rules - The Traffic Director
```yaml
spec:
  rules:
  - host: pet-shelter.local
```

**Host-based routing**: All rules apply only when someone accesses `pet-shelter.local`. This means:
- You need to add `pet-shelter.local` to your `/etc/hosts` file (pointing to your cluster IP)
- Or use `minikube tunnel` and map the host appropriately

### Path-based Routing - Different Paths, Different Services

```yaml
paths:
- path: /api
  pathType: Prefix
  backend:
    service:
      name: backend-service
      port:
        number: 5500
- path: /
  pathType: Prefix  
  backend:
    service:
      name: frontend-service
      port:
        number: 80
```

**How the routing works:**

1. **API Requests** (`/api/*`):
   - Any request starting with `/api` (like `/api/pets`, `/api/pets/123`)
   - Gets routed to `backend-service` on port `5500`
   - The NGINX rewrite rule removes `/api` prefix before forwarding

2. **Frontend Requests** (`/*`):
   - Any other request (like `/`, `/pets`, `/add-pet`)
   - Gets routed to `frontend-service` on port `80`
   - Serves the React application

### PathType: Prefix Explained

`pathType: Prefix` means the path matching is done by prefix. So:
- `/api` matches `/api`, `/api/pets`, `/api/pets/123`, etc.
- `/` matches everything else (it's the catch-all)

**Order matters!** Kubernetes processes paths from most specific to least specific, so `/api` is checked before `/`.

## How This Enables Our 3-Tier Architecture

```
[Internet] → [Ingress] → [Frontend Service] → [Frontend Pods]
                    ↘ → [Backend Service]  → [Backend Pods] → [MongoDB]
```

1. **User visits `pet-shelter.local`** → Routes to React frontend
2. **Frontend makes API calls to `pet-shelter.local/api/pets`** → Routes to Node.js backend
3. **Backend connects to MongoDB** → Internal cluster communication

## Benefits of Using Ingress

1. **Single Entry Point**: Instead of multiple LoadBalancers or NodePorts, you have one entry point
2. **Path-based Routing**: Different URLs can go to different services
3. **Cost Effective**: Only one external IP/load balancer needed
4. **SSL Termination**: Can handle HTTPS certificates (not used in our example)
5. **Advanced Features**: Rate limiting, authentication, etc.

## Setting Up for Local Development

### With Minikube:

1. **Enable Ingress addon:**
   ```bash
   minikube addons enable ingress
   ```

2. **Get Minikube IP:**
   ```bash
   minikube ip
   ```

3. **Update your `/etc/hosts` file:**
   ```bash
   echo "$(minikube ip) pet-shelter.local" | sudo tee -a /etc/hosts
   ```

4. **Access the application:**
   - Frontend: `http://pet-shelter.local`
   - API: `http://pet-shelter.local/api/pets`

### Alternative: Port Forwarding (Simpler for Testing)

If Ingress seems complex, you can use port forwarding for testing:

```bash
# Frontend
kubectl port-forward service/frontend-service 3000:80 -n pet-shelter

# Backend  
kubectl port-forward service/backend-service 5500:5500 -n pet-shelter
```

Then access:
- Frontend: `http://localhost:3000`
- API: `http://localhost:5500/api/pets`

## Common Issues and Solutions

### 1. Ingress Controller Not Running
**Problem**: Ingress resource exists but traffic doesn't route  
**Solution**: Ensure NGINX Ingress Controller is installed and running

### 2. Host Not Resolving
**Problem**: `pet-shelter.local` doesn't resolve  
**Solution**: Add entry to `/etc/hosts` or use `minikube tunnel`

### 3. Backend API Calls Failing
**Problem**: Frontend can't reach backend through Ingress  
**Solution**: Check that frontend is making calls to the same host (not localhost)

## Educational Value

This Ingress configuration demonstrates:
- **Microservices Architecture**: How different services can be accessed through a single entry point
- **Path-based Routing**: Real-world pattern for separating frontend and API traffic
- **Kubernetes Networking**: How services communicate within a cluster
- **Production Concepts**: SSL termination, load balancing, and traffic management

This setup prepares you for real-world Kubernetes deployments where Ingress is essential for managing external traffic efficiently.