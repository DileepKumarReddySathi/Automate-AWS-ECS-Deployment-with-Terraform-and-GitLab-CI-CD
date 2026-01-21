# AWS ECS Deployment with Terraform and GitLab CI/CD (or GitHub Actions)

This project demonstrates an automated deployment pipeline for a containerized Node.js application on AWS Elastic Container Service (ECS) using Terraform for infrastructure provisioning and GitLab CI/CD (or GitHub Actions) for continuous deployment.

## Project Structure

- `app/`: Source code for the Node.js Express application.
- `terraform/`: Infrastructure as Code configuration files.
- `.gitlab-ci.yml`: GitLab CI/CD pipeline definition.
- `.github/workflows/main.yml`: GitHub Actions workflow definition.
- `Dockerfile`: Instructions for building the application container image.

## Prerequisites

- **AWS Account**: Active AWS account with programmatic access.
- **Terraform**: Installed locally (v1.0+).
- **AWS CLI**: Installed and configured.
- **Docker**: Installed locally.
- **GitLab/GitHub Account**: For running the CI/CD pipeline.

## GitHub Actions Setup

To use GitHub Actions, you must set these as **Secrets** in your GitHub repository:

1.  Go to **Settings > Secrets and variables > Actions > New repository secret**.
2.  Add:
    - `AWS_ACCESS_KEY_ID`: Your AWS Access Key.
    - `AWS_SECRET_ACCESS_KEY`: Your AWS Secret Key.

The workflow file `.github/workflows/main.yml` will automatically verify credentials, build the image, push to ECR, and deploy to ECS on every push to `main`.
