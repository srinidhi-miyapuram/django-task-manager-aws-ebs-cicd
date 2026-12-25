# django-task-manager-aws-cicd
Django Task Manager deployed on AWS using Jenkins CI/CD, GitHub Webhooks, EC2, Elastic Beanstalk, RDS PostgreSQL, S3, Docker, and automated deployment scripts.

# Django Task Manager – AWS Cloud Deployment & CI/CD

A Django-based task management application deployed on AWS, with automated CI/CD using Jenkins and GitHub.

## Project Overview

This project demonstrates the deployment and automation of a Python Django application using AWS infrastructure and DevOps tools.

The application is deployed on Amazon EC2, with an additional Elastic Beanstalk deployment workflow being developed to explore managed application deployment.

## Architecture

**Application:** Django + Python + Gunicorn

**Web Server:** Nginx

**Database:** Amazon RDS – PostgreSQL

**Cloud Platform:** AWS

**CI/CD:** Jenkins + GitHub Webhooks

**Deployment Targets:** Amazon EC2 and AWS Elastic Beanstalk

## Technologies Used

- AWS EC2
- AWS Elastic Beanstalk
- Amazon RDS – PostgreSQL
- Amazon S3
- AWS IAM
- AWS VPC and Security Groups
- Python and Django
- Jenkins
- Docker
- Git and GitHub
- Linux
- Nginx and Gunicorn

## Implemented Features

- Developed a Django-based task management application.
- Configured PostgreSQL database connectivity using Amazon RDS.
- Deployed the Django application on EC2 using Gunicorn and Nginx.
- Configured Jenkins running in a Docker container.
- Integrated GitHub Webhooks to trigger Jenkins pipelines automatically when code changes are pushed.
- Implemented automated application deployment from Jenkins to a separate EC2 instance over private network connectivity.
- Automated dependency installation, database migration, static file collection, and Gunicorn service restart.
- Configured an AWS Elastic Beanstalk deployment workflow using application versions and S3 source bundles.
- Added Elastic Beanstalk post-deployment hooks for Django migrations and static file collection.

## CI/CD Workflow

1. Developer pushes code to GitHub.
2. GitHub Webhook triggers Jenkins.
3. Jenkins checks out the latest source code.
4. Pipeline performs application checks and prepares the deployment package.
5. Jenkins deploys the application to the configured AWS deployment target.
6. Deployment scripts install dependencies, run migrations, collect static files, and restart the application service.
7. Deployment status is verified.

## Deployment Approaches

### 1. Jenkins → EC2

Implemented automated deployment to an EC2 instance using SSH over private VPC connectivity.

### 2. Jenkins → AWS Elastic Beanstalk

Implemented application packaging, S3 source bundle upload, application version creation, and environment update automation.

The EB deployment workflow is currently undergoing database connectivity and deployment-health validation.

## Key Learning Outcomes

- AWS infrastructure provisioning and configuration.
- CI/CD pipeline implementation using Jenkins.
- GitHub Webhook integration.
- Linux server administration and service management.
- AWS IAM permissions and role-based access.
- VPC networking and security group troubleshooting.
- Django application deployment and production configuration.
- Managed deployment using AWS Elastic Beanstalk.

## Future Enhancements

- Complete and validate Elastic Beanstalk deployment.
- Store application secrets securely using AWS Secrets Manager.
- Configure static file hosting using Amazon S3.
- Add automated testing to the Jenkins pipeline.
- Introduce deployment notifications and monitoring.
- Improve deployment rollback and release management.


