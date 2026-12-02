# Infrastructure as Code & DevSecOps Pipeline – Spring PetClinic

A Cloud & DevOps project based on the Spring PetClinic application, focused on containerization, infrastructure automation, CI/CD pipelines, security scanning, monitoring, and deployment practices.

The project demonstrates how DevOps tools and practices can be integrated into the application lifecycle, from building and containerizing an application to automating infrastructure configuration and validating security.

> **Original application:** [Spring PetClinic](https://github.com/spring-projects/spring-petclinic)

## 1. Project Overview

The objective of this project is to implement and demonstrate a DevOps workflow around a Java Spring Boot application.

The project covers:

- Application containerization with Docker.
- Multi-container application management with Docker Compose.
- CI/CD automation with GitHub Actions.
- Infrastructure as Code using Terraform.
- Security analysis using Trivy and Checkov.
- Kubernetes deployment configuration.
- Application deployment in an Ubuntu virtual machine.
- Infrastructure and application monitoring.

## 2. Technology Stack

| Category | Technologies |
|---|---|
| Application | Java, Spring Boot, Maven |
| Containerization | Docker, Docker Compose |
| Infrastructure as Code | Terraform |
| CI/CD | GitHub Actions |
| DevSecOps | Trivy, Checkov |
| Orchestration | Kubernetes |
| Database | PostgreSQL |
| Monitoring | Prometheus, Grafana |
| Operating System | Ubuntu, Linux |
| Version Control | Git, GitHub |

## 3. Project Architecture

The project follows a containerized deployment approach, with infrastructure configuration and automated validation integrated into the development workflow.

### Main components

- **Spring PetClinic:** Java Spring Boot sample application.
- **Docker:** Packages the application into a container image.
- **Docker Compose:** Manages the application and database services.
- **Terraform:** Defines Docker infrastructure resources as code.
- **GitHub Actions:** Automates build, validation, and security-check workflows.
- **Trivy:** Scans container images for known vulnerabilities.
- **Checkov:** Performs security analysis on supported infrastructure and Dockerfile configurations.
- **PostgreSQL:** Provides persistent database storage.
- **Kubernetes:** Provides deployment manifests for container orchestration.

### Architecture overview

```text
                   Developer
                       |
                       v
                  GitHub Repo
                       |
                       v
                GitHub Actions
                       |
          +------------+------------+
          |            |            |
          v            v            v
       Build &       Terraform    Security
        Test        Validation     Scans
          |            |          /      \
          v            v         v        v
      Docker Image   Terraform  Trivy   Checkov
          |         Configuration
          v
    Container Deployment
          |
     +----+-----+
     |          |
     v          v
 PetClinic  PostgreSQL
 Application  Database
          |
          v
     Ubuntu VM
```

## 4. Containerization with Docker

Docker is used to package the Spring PetClinic application into a container image.

The repository includes:

- `Dockerfile`: Defines the application container image.
- `Dockerfile.multistage`: Provides a multi-stage container build configuration.
- `docker-compose.yml`: Defines the application and database services.
- `docker-compose.deploy.yml`: Provides a deployment-oriented Compose configuration.

### Build the Docker image

```bash
docker build -t petclinic:latest .
```

### Start the application

```bash
docker compose up -d --build
```

### Check running containers

```bash
docker compose ps
```

### View application logs

```bash
docker compose logs -f
```

### Stop the services

```bash
docker compose down
```

## 5. CI/CD Automation with GitHub Actions

GitHub Actions is used to automate application build and validation workflows.

The repository contains workflow definitions under:

```text
.github/workflows/
```

The CI/CD approach includes:

- Repository checkout.
- Application build and test execution.
- Docker image build and delivery steps, where configured.
- Automated infrastructure validation.
- Security checks.

### Terraform and Checkov workflow

A dedicated workflow is available:

```text
.github/workflows/terraform-checkov.yml
```

It contains two independent jobs.

**Job 1 – Terraform Validation**

- Checks Terraform formatting using `terraform fmt`.
- Initializes the Terraform configuration.
- Validates the Terraform configuration using `terraform validate`.

**Job 2 – Dockerfile Security Scan**

- Installs Checkov.
- Scans the root Dockerfile using the Dockerfile framework.

The workflow can be triggered by pushes and pull requests affecting the relevant files, or manually through GitHub Actions.

## 6. Infrastructure as Code with Terraform

Terraform is used to describe Docker infrastructure resources through declarative configuration files.

The Terraform configuration is located in:

```text
terraform/
```

### Infrastructure resources defined

- Docker network for application communication.
- Persistent Docker volume for PostgreSQL data.
- PostgreSQL Docker image and container.
- PetClinic Docker image and application container.
- Container port mappings.
- Environment variables and database connection settings.
- PostgreSQL health check.

### Terraform project structure

```text
terraform/
├── main.tf
├── providers.tf
├── versions.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example
└── .terraform.lock.hcl
```

### Terraform validation

Run the following commands from the repository root:

```bash
terraform -chdir=terraform fmt -check -recursive
terraform -chdir=terraform init
terraform -chdir=terraform validate
```

The configuration has been formatted, initialized, and validated successfully.

**Important:** The Terraform configuration describes a separate Docker-based deployment. It does not provision the VMware virtual machine itself. The Terraform deployment with `terraform apply` remains to be executed and tested.

## 7. DevSecOps – Security Scanning

Security checks are integrated into the project to identify potential vulnerabilities and configuration weaknesses.

### Trivy

Trivy is used to scan container images and identify known vulnerabilities.

Example:

```bash
trivy image petclinic:latest
```

Trivy classifies detected vulnerabilities by severity:

- CRITICAL
- HIGH
- MEDIUM
- LOW

### Checkov

Checkov is integrated into GitHub Actions to perform automated security analysis.

The current workflow scans the root Dockerfile:

```bash
checkov --file Dockerfile --framework dockerfile
```

Checkov can also analyze supported Terraform and Kubernetes configurations. Its results depend on the supported resource types and policies.

## 8. Kubernetes Deployment Configuration

The repository contains a `k8s/` directory with Kubernetes deployment manifests.

These files provide configuration for application orchestration and related resources.

Typical Kubernetes resources include:

- Deployments.
- Services.
- ConfigMaps.
- Secrets, where configured.

Directory:

```text
k8s/
```

The manifests provide a foundation for deploying the application to a Kubernetes cluster.

**Project status:** Kubernetes configuration files are available in the repository. A complete Kubernetes deployment and validation must be confirmed separately.

## 9. Deployment Environment

The application has been deployed and made accessible in an Ubuntu virtual machine hosted using VMware Workstation.

The environment uses Docker and Docker Compose to run the application and its supporting services.

Application access on the local lab network:

```text
192.168.81.130:8081
```

The address is specific to the local lab environment and may differ in another deployment.

### Useful commands

```bash
docker compose ps
docker compose images
docker compose logs --tail=50
```

## 10. Project Structure

```text
petclinic/
│
├── .github/
│   └── workflows/
│       └── terraform-checkov.yml
│
├── terraform/
│   ├── main.tf
│   ├── providers.tf
│   ├── versions.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── terraform.tfvars.example
│
├── k8s/
│
├── src/
│
├── Dockerfile
├── Dockerfile.multistage
├── docker-compose.yml
├── docker-compose.deploy.yml
├── pom.xml
├── mvnw
├── README.md
└── .gitignore
```

## 11. Project Status

| Component | Status |
|---|---|
| Spring PetClinic application | Existing open-source application |
| Docker containerization | Implemented |
| Docker Compose | Implemented |
| Ubuntu deployment | Deployed and accessible |
| GitHub Actions | Workflow configurations available |
| Trivy | Used for container image scanning |
| Terraform | Configuration created and validated |
| Checkov | Integrated into Dockerfile security workflow |
| Kubernetes | Deployment manifests available |
| Terraform infrastructure deployment | Pending execution and testing |

## 12. Key Learning Outcomes

Through this project, I worked on:

- Containerizing a Java Spring Boot application with Docker.
- Managing application services and dependencies using Docker Compose.
- Automating CI/CD workflows with GitHub Actions.
- Defining Docker infrastructure resources using Terraform.
- Validating Infrastructure as Code configurations.
- Integrating security scanning into CI/CD workflows using Trivy and Checkov.
- Preparing Kubernetes deployment configurations.
- Deploying and troubleshooting containerized applications on Ubuntu.

## 13. Original Application and Attribution

This project uses [Spring PetClinic](https://github.com/spring-projects/spring-petclinic), an open-source sample application maintained by the Spring community.

The original application's license and attribution are retained.

The DevOps configurations, infrastructure definitions, automation workflows, and deployment work added to this repository demonstrate the application of Cloud & DevOps practices to an existing application.

---

**Author:** Sadok Slama  
**Specialization:** Cloud & DevOps Engineering  
**Institution:** ESPRIT  
**GitHub:** [sadok-slama](https://github.com/sadok-slama)
