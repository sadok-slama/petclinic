# Infrastructure as Code & DevSecOps Pipeline

A DevOps project based on the Spring PetClinic application, focused on containerization, deployment automation, CI/CD practices, and security integration.

The project uses Spring PetClinic as a sample application to demonstrate how DevOps tools and practices can be applied to automate application delivery and improve deployment reliability.

---

## 1. Project Overview

The objective of this project is to implement a DevOps workflow around a Java Spring Boot application by integrating containerization, CI/CD automation, security scanning, and deployment configurations.

The project focuses on:

- Containerizing the application using Docker.
- Managing application services and dependencies with Docker Compose.
- Automating build and delivery steps through GitHub Actions.
- Integrating security scanning into the development workflow.
- Preparing Kubernetes deployment configurations.
- Deploying and running the application in an Ubuntu environment.

**Original application:** [Spring PetClinic](https://github.com/spring-projects/spring-petclinic)

---

## 2. Technology Stack

| Category | Technologies |
|---|---|
| Application | Java, Spring Boot, Maven |
| Containerization | Docker, Docker Compose |
| CI/CD | GitHub Actions |
| Security | Trivy |
| Orchestration | Kubernetes |
| Database | PostgreSQL |
| Operating System | Ubuntu, Linux |
| Version Control | Git, GitHub |

---

## 3. Project Architecture

The project follows a containerized deployment approach.

The main components are:

- **Spring PetClinic:** Java Spring Boot application.
- **Docker:** Builds the application image.
- **Docker Compose:** Defines and manages the application and database services.
- **GitHub Actions:** Automates the CI/CD workflow.
- **Trivy:** Scans container images and identifies known vulnerabilities.
- **Kubernetes:** Provides deployment manifests for container orchestration.
- **PostgreSQL:** Provides persistent database storage.

### Architecture Overview

```text
                  Developer
                      |
                      v
                 GitHub Repo
                      |
                      v
              GitHub Actions
                      |
             +--------+--------+
             |                 |
             v                 v
        Build & Test      Security Scan
             |                 |
             v                 v
        Docker Image         Trivy
             |
             v
       Container Deployment
             |
       +-----+------+
       |            |
       v            v
   PetClinic    PostgreSQL
   Application   Database
       |
       v
  Ubuntu Environment
```

---

## 4. Containerization with Docker

The application is packaged into a Docker image to provide a consistent runtime environment.

The repository includes:

- `Dockerfile`: Defines the application container image.
- `Dockerfile.multistage`: Provides a multi-stage container build configuration.
- `docker-compose.yml`: Defines the application and database services.
- `docker-compose.deploy.yml`: Provides a deployment-oriented Compose configuration.

### Build the Docker Image

```bash
docker build -t petclinic:latest .
```

### Start the Application

```bash
docker compose up -d --build
```

### Check Running Containers

```bash
docker compose ps
```

### View Application Logs

```bash
docker compose logs -f
```

### Stop the Services

```bash
docker compose down
```

---

## 5. CI/CD Automation with GitHub Actions

GitHub Actions is used to automate parts of the application delivery workflow.

The CI/CD workflow is designed to integrate the following stages:

1. Source code checkout.
2. Application build using Maven.
3. Build validation and tests.
4. Docker image build.
5. Security scanning.
6. Container image publication or deployment, depending on the configured workflow.

The workflow definitions are located in:

```text
.github/workflows/
```

The objective is to reduce repetitive manual operations and make the application delivery process more consistent.

---

## 6. DevSecOps – Security Scanning

Security scanning is an important part of the project.

Trivy is used to identify known vulnerabilities in container images and application dependencies.

Example command:

```bash
trivy image petclinic:latest
```

Trivy can identify vulnerabilities and classify them by severity, including:

- CRITICAL
- HIGH
- MEDIUM
- LOW

The scan results can help identify outdated or vulnerable dependencies and support remediation before deployment.

---

## 7. Kubernetes Deployment Configuration

The repository contains a `k8s/` directory for Kubernetes deployment configurations.

These manifests describe the resources required to deploy the application in a Kubernetes environment.

Typical Kubernetes resources include:

- Deployments
- Services
- ConfigMaps
- Secrets, where configured

Directory:

```text
k8s/
```

The manifests provide a foundation for moving from a Docker Compose deployment to container orchestration with Kubernetes.

**Project status:** The presence of Kubernetes manifests does not by itself mean that the application has been deployed and validated on a Kubernetes cluster. Execution and validation must be confirmed separately.

---

## 8. Deployment Environment

The application has been deployed and made accessible in an Ubuntu virtual machine.

The deployment environment uses Docker and Docker Compose to run the application and its supporting services.

Application access:

```text
http://192.168.81.130:8081
```

The address above is specific to the local lab environment and may differ in another deployment.

Useful commands:

```bash
docker compose ps
docker compose images
docker compose logs --tail=50
```

---

## 9. Repository Structure

```text
petclinic/
│
├── .github/
│   └── workflows/
│
├── k8s/
│
├── Dockerfile
├── Dockerfile.multistage
├── docker-compose.yml
├── docker-compose.deploy.yml
│
├── pom.xml
├── mvnw
│
├── src/
│
└── README.md
```

---

## 10. Project Status

The project combines application containerization, CI/CD configuration, security practices, and deployment preparation.

| Component | Status |
|---|---|
| Spring PetClinic application | Existing open-source application |
| Docker containerization | Implemented |
| Docker Compose | Implemented |
| Ubuntu deployment | Deployed and accessible |
| GitHub Actions | Workflow configuration available |
| Trivy | Security scanning configuration available |
| Kubernetes | Deployment manifests available |

The execution and validation status of each CI/CD, security, and Kubernetes component should be checked against the corresponding workflow runs and test results.

---

## 11. Key Learning Outcomes

Through this project, I worked on:

- Containerizing a Java application with Docker.
- Managing multi-container environments using Docker Compose.
- Structuring CI/CD workflows with GitHub Actions.
- Integrating container security scanning into a DevOps workflow.
- Preparing Kubernetes deployment configurations.
- Deploying and troubleshooting containerized applications on Ubuntu.

---

## 12. Original Application and Attribution

This project uses **Spring PetClinic**, an open-source sample application maintained by the Spring community.

The original application is available here:

https://github.com/spring-projects/spring-petclinic

The DevOps configurations, deployment work, and automation added in this repository are intended to demonstrate the application of Cloud & DevOps practices to this existing application.

The original application's license and attribution are retained.

---

**Author:** Sadok Slama  
**Specialization:** Cloud & DevOps Engineering  
**Institution:** ESPRIT  
**GitHub:** https://github.com/sadok-slama
