# DevOps Trainee – Practical Assessment
### Submitted to AccuKnox

**Candidate:** Vaishnavi Bhoite  
**Role:** DevOps Trainee  
**Assessment:** Practical Technical Assessment

---

## 1. Introduction

As part of the AccuKnox DevOps Trainee practical assessment, I worked on containerization, CI/CD automation, Kubernetes deployment, and Linux shell scripting.

The objective was to get hands-on experience with commonly used DevOps tools and understand how applications can be built, deployed, monitored, and backed up.

I completed the following tasks:

- Containerization and Kubernetes deployment of the Wisecow application.
- Automation of Docker image build and push using GitHub Actions.
- Linux system health monitoring using Bash.
- Automated directory backup and upload to AWS S3 using Bash.

---

## 2. Task 1 – Containerization and Deployment of Wisecow Application

**Application Source:** https://github.com/nyrahul/wisecow

### Objective

To containerize the Wisecow application, deploy it on Kubernetes, and automate Docker image building and publishing through GitHub Actions.

### Tools and Technologies

- AWS EC2
- Amazon EKS
- Docker
- Kubernetes
- Docker Hub
- GitHub Actions
- Git and GitHub
- Linux

### Implementation

**A. Docker Containerization**

I created a Dockerfile using Ubuntu as the base image and installed the required dependencies, including Fortune and Cowsay.

I copied the application script into the image, configured the required permissions, and exposed port 4499.

I then built and tested the Docker image locally to verify that the application was running inside the container.

**B. GitHub Actions – CI/CD Automation**

I created a GitHub Actions workflow to automate Docker image creation and publishing.

The workflow performs these steps:

1. Checks out the GitHub repository.
2. Authenticates with Docker Hub using GitHub Secrets.
3. Builds the Docker image whenever code is pushed to the main branch.
4. Pushes the image to Docker Hub.
5. Creates `latest` and Git commit SHA image tags.

**C. Kubernetes Deployment**

I configured an Amazon EKS cluster with two worker nodes.

I created Kubernetes manifests to deploy the application with two replicas and expose it through a Kubernetes Service.

The deployment uses the Docker image published to Docker Hub.

**Kubernetes configuration:**

| Component | Configuration |
|---|---|
| Deployment | wisecow-deployment |
| Replicas | 2 |
| Container Port | 4499 |
| Service | wisecow-service |
| Service Type | LoadBalancer |
| Service Port | 80 |
| Target Port | 4499 |

**Files created:**
- `Dockerfile`
- `.github/workflows/docker-build.yml`
- `k8s/deployment.yaml`
- `k8s/service.yaml`

---

## 3. Task 2 – Linux System Health Monitoring Script

**File:** `scripts/system_health.sh`

### Objective

To create a Bash script that checks the basic health of a Linux system and displays alerts when resource usage exceeds predefined thresholds.


