# django-task-manager-aws-cicd
Django Task Manager deployed on AWS using Jenkins CI/CD, GitHub Webhooks, EC2, Elastic Beanstalk, RDS PostgreSQL, S3, Docker, and automated deployment scripts.

# Django Task Manager | AWS Cloud & DevOps Project

A Django-based task management application deployed on AWS with automated CI/CD pipelines using Jenkins and GitHub Webhooks.

This project demonstrates practical implementation of AWS cloud infrastructure, application deployment, CI/CD automation, Linux administration, and managed application deployment.

## Project Overview

The objective of this project is to build and deploy a Python Django application using AWS services and automate the deployment process through Jenkins.

Two deployment approaches are explored:

1. Jenkins → Amazon EC2
2. Jenkins → AWS Elastic Beanstalk

## Technology Stack

| Category | Technologies |
|---|---|
| Programming | Python, Django |
| Cloud | AWS |
| Compute | EC2, Elastic Beanstalk |
| Database | Amazon RDS, PostgreSQL |
| Storage | Amazon S3 |
| CI/CD | Jenkins, GitHub Webhooks |
| Containerization | Docker |
| Web Server | Nginx |
| Application Server | Gunicorn |
| Networking | VPC, Security Groups |
| Operating System | Linux |
| Version Control | Git, GitHub |

## Architecture

GitHub → GitHub Webhook → Jenkins (Docker) → AWS Deployment Target → Django Application → Amazon RDS PostgreSQL

## Project Implementation

### 1. Django Application Deployment on EC2

- Deployed Django application on Amazon EC2.
- Configured Nginx as a reverse proxy.
- Configured Gunicorn as the application server.
- Integrated Amazon RDS PostgreSQL.
- Configured application services using systemd.

### 2. Jenkins CI/CD Automation

- Configured Jenkins inside a Docker container.
- Integrated GitHub Webhooks for automatic pipeline triggering.
- Implemented Jenkins Pipeline for application deployment.
- Configured secure SSH connectivity between Jenkins and the EC2 deployment instance using private VPC networking.
- Automated dependency installation, database migrations, static file collection, and service restart.

### 3. AWS Elastic Beanstalk Deployment

- Created an Elastic Beanstalk Python application environment.
- Automated application packaging and S3 source bundle upload.
- Implemented application version creation and environment update through AWS CLI.
- Configured post-deployment hooks for Django migrations and static file collection.
- Working on database connectivity, deployment consistency, and environment health validation.

## Key DevOps Concepts Practiced

- CI/CD pipeline implementation
- GitHub Webhook integration
- AWS IAM roles and permissions
- VPC networking and Security Groups
- EC2 application deployment
- Elastic Beanstalk application version management
- Docker-based Jenkins setup
- Linux service management
- Database connectivity troubleshooting
- Application deployment automation

## Repository Structure

```text
django-task-manager/
├── README.md
├── docs/
└── django-task-manager/
    ├── config/
    ├── tasks/
    ├── templates/
    ├── static/
    ├── .ebextensions/
    ├── .platform/
    ├── Jenkinsfile
    ├── Procfile
    ├── manage.py
    └── requirements.txt
```

## Future Enhancements

- Complete Elastic Beanstalk deployment validation.
- Integrate AWS Secrets Manager for application secrets.
- Configure S3 for static file hosting.
- Add automated tests to the Jenkins pipeline.
- Implement deployment notifications and monitoring.
- Improve rollback and release management.

## Learning Outcomes

Hands-on experience in deploying Python applications on AWS, automating deployments using Jenkins, managing cloud infrastructure, troubleshooting networking and IAM issues, and working with AWS managed application services.

