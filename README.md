# Wisecow Application – Docker, Kubernetes & CI/CD

## Project Overview

This project demonstrates the containerization and deployment of the Wisecow Bash application using Docker and Kubernetes. GitHub Actions is used to automate Docker image building and publishing to GitHub Container Registry (GHCR).

HTTPS communication is configured using Kubernetes Ingress, NGINX, and TLS certificates.

## Technologies Used

- Docker
- Kubernetes
- Minikube
- kubectl
- GitHub Actions
- GitHub Container Registry (GHCR)
- NGINX Ingress Controller
- OpenSSL
- Linux / Bash

## Project Architecture

```text
             Developer
                 |
                 v
             GitHub Repo
                 |
                 v
          GitHub Actions
                 |
                 v
          Docker Build
                 |
                 v
       GitHub Container Registry
                 
                 Kubernetes
                 
              User Browser
                 |
                 v
        HTTPS - wisecow.local
                 |
                 v
          NGINX Ingress
                 |
            TLS Secret
                 |
                 v
          Kubernetes Service
                 |
          -----------------
          |               |
          v               v
       Pod 1             Pod 2
          |               |
          -----------------
                 |
                 v
          Wisecow App
```

## Project Structure

```text
wisecow-main/
│
├── .github/
│   └── workflows/
│       └── ci-cd.yml
│
├── k8s/
│   ├── deployment.yaml
│   ├── service.yaml
│   └── ingress.yaml
│
├── Dockerfile
├── wisecow.sh
├── README.md
└── .gitignore
```

## 1. Docker Containerization

The Wisecow application is containerized using a Dockerfile.

The Docker image installs the required dependencies:
- Bash
- Fortune
- Cowsay
- Netcat

### Build Docker Image

```bash
docker build -t wisecow-app:1.0 .
```

### Run Docker Container

```bash
docker run -d --name wisecow-test -p 4499:4499 wisecow-app:1.0
```

### Access Application

```text
http://localhost:4499
```

## 2. Kubernetes Deployment

Minikube is used to run the Kubernetes cluster locally.

### Start Minikube

```bash
minikube start --driver=docker
```

### Load Docker Image into Minikube

```bash
minikube image load wisecow-app:1.0
```

### Deploy Application

```bash
kubectl apply -f k8s/deployment.yaml
```

### Create Kubernetes Service

```bash
kubectl apply -f k8s/service.yaml
```

### Verify Deployment

```bash
kubectl get pods
kubectl get deployments
kubectl get services
```

The application is deployed with two replicas for availability.

## 3. GitHub Actions CI/CD Pipeline

GitHub Actions automates the Docker image build and publishing process.

The workflow is configured in:

`.github/workflows/ci-cd.yml`

### Pipeline Steps

1. Checkout the source code.
2. Authenticate with GitHub Container Registry.
3. Set up Docker Buildx.
4. Build the Docker image.
5. Push the image to GHCR.

### Docker Image

```text
ghcr.io/jahnavi2909/wisecow-app:latest
```

The workflow runs automatically when code is pushed to the GitHub repository.

## 4. HTTPS Configuration Using TLS

HTTPS is configured using the NGINX Ingress Controller and a self-signed TLS certificate.

### Enable NGINX Ingress

```bash
minikube addons enable ingress
```

### Generate TLS Certificate

Using OpenSSL in Git Bash:

```bash
MSYS_NO_PATHCONV=1 openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout tls.key -out tls.crt -subj "/CN=wisecow.local" -addext "subjectAltName=DNS:wisecow.local"
```

### Create Kubernetes TLS Secret

```bash
kubectl create secret tls wisecow-tls --cert=tls.crt --key=tls.key
```

### Apply Ingress Configuration

```bash
kubectl apply -f k8s/ingress.yaml
```

### Start Minikube Tunnel

Run Command Prompt as Administrator:

```bash
minikube tunnel
```

Keep the tunnel running.

### Configure Windows Hosts File

Open the following file as Administrator:

```text
C:\Windows\System32\drivers\etc\hosts
```

Add:

```text
127.0.0.1 wisecow.local
```

### Access Application Using HTTPS

```text
https://wisecow.local
```

**Note:** The project uses a self-signed certificate for local testing. Browsers may display a security warning because the certificate is not issued by a publicly trusted certificate authority.

### Verify HTTPS

```bash
curl -k -I https://wisecow.local
```

## 5. Security Considerations

- HTTPS traffic is configured through TLS.
- TLS certificates are stored in a Kubernetes Secret.
- Private TLS key files are excluded from Git using `.gitignore`.
- GitHub Actions uses `GITHUB_TOKEN` for GHCR authentication.
- Kubernetes resources are maintained using YAML configuration files.

## Conclusion

This project demonstrates practical experience with Docker containerization, Kubernetes deployment, CI/CD automation using GitHub Actions, container image publishing through GHCR, and HTTPS configuration using NGINX Ingress and TLS.

## Author

**Jahnavi Boyina**

GitHub: https://github.com/Jahnavi2909