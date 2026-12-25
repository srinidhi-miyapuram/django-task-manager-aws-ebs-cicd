# django-task-manager-aws-cicd
Django Task Manager deployed on AWS using Jenkins CI/CD, GitHub Webhooks, EC2, Elastic Beanstalk, RDS PostgreSQL, S3, Docker, and automated deployment scripts.

# Django Task Manager – AWS Cloud & DevOps Portfolio

A Python Django application used to explore AWS cloud infrastructure, containerization, deployment automation, and CI/CD implementation.

This project demonstrates multiple approaches to deploying and managing a Django application on AWS, including EC2, ECS, and Elastic Beanstalk, with Kubernetes deployment exploration using EKS.

## Project Objectives

- Deploy and operate a Django application on AWS.
- Explore container-based and managed application deployment.
- Automate application delivery using Jenkins and GitHub Webhooks.
- Integrate managed PostgreSQL database services.
- Implement secure AWS networking and application configuration.
- Practice Linux administration and cloud troubleshooting.

## Technology Stack

**Programming:** Python, Django, Boto3

**Cloud:** AWS EC2, ECS, EKS, Elastic Beanstalk, RDS, S3, IAM, VPC, ALB, Secrets Manager, CloudWatch

**DevOps:** Jenkins, Docker, Git, GitHub Webhooks, CI/CD

**Infrastructure & OS:** Linux, Nginx, Gunicorn, Terraform

**Database:** PostgreSQL

**Monitoring & Logging:** ELK Stack, Kibana

## Deployment Implementations

### 1. AWS EC2 – Jenkins CI/CD

**Status: Implemented**

Architecture:

GitHub → GitHub Webhook → Jenkins (Docker on EC2) → Target EC2 → Django Application

Implementation:
- Configured Jenkins inside a Docker container.
- Integrated GitHub Webhooks for automatic pipeline triggering.
- Configured private SSH connectivity between Jenkins and the application EC2 instance.
- Automated code checkout and deployment.
- Automated dependency installation, Django migrations, static file collection, and Gunicorn service restart.
- Configured Nginx as a reverse proxy to Gunicorn.

### 2. AWS ECS – Containerized Django Deployment

**Status: Implemented**

Architecture:

Docker Image → Amazon ECS → Application Load Balancer → Django Application → Amazon RDS PostgreSQL

Implementation:
- Containerized the Django application.
- Deployed the application using Amazon ECS.
- Configured an Application Load Balancer.
- Integrated Amazon RDS PostgreSQL.
- Used AWS Secrets Manager for database credentials.
- Configured IAM permissions and security groups.
- Troubleshot application startup, database connectivity, migrations, and CSRF configuration.

### 3. AWS Elastic Beanstalk – Managed Application Deployment

**Status: In progress**

Implementation:
- Automated application packaging and S3 source bundle upload.
- Created Elastic Beanstalk application versions.
- Configured environment updates through AWS CLI.
- Added post-deployment hooks for Django migrations and static file collection.
- Working on database connectivity, deployment consistency, and environment health validation.

### 4. AWS EKS – Kubernetes Exploration

**Status: Infrastructure and deployment learning**

Areas explored:
- EKS cluster creation and node groups.
- Amazon ECR container image workflow.
- Kubernetes networking and service configuration.
- CoreDNS, VPC CNI, and EBS CSI troubleshooting.
- Cluster add-ons and workload deployment concepts.

## CI/CD Workflow

1. Developer pushes changes to GitHub.
2. GitHub Webhook triggers Jenkins.
3. Jenkins checks out the source code.
4. Pipeline validates and prepares the application.
5. Deployment is initiated on the selected AWS target.
6. Application dependencies and deployment tasks are executed.
7. Application and deployment status are verified.

## Additional Cloud Engineering Experience

- AWS infrastructure automation using Python and Boto3.
- Infrastructure provisioning and configuration using Terraform.
- Linux administration and troubleshooting.
- Cloud monitoring with Amazon CloudWatch.
- ELK proof of concept for health notifications and Helix incident integration.

## Future Improvements

- Complete Elastic Beanstalk deployment validation.
- Automate infrastructure provisioning using Terraform.
- Introduce automated testing and code-quality checks.
- Implement secure static asset hosting through Amazon S3.
- Improve monitoring, alerting, and deployment rollback.
- Explore Kubernetes CI/CD automation.

## Learning Outcomes

This project focuses on practical AWS cloud engineering, application deployment, CI/CD automation, containerization, infrastructure troubleshooting, and production-oriented operational practices.
