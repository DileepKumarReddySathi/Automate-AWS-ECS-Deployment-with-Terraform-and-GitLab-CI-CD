# AWS ECS Deployment with Terraform and GitLab CI/CD

This project demonstrates an automated deployment pipeline for a containerized Node.js application on AWS Elastic Container Service (ECS) using Terraform for infrastructure provisioning and GitLab CI/CD for continuous deployment.

## Project Structure

- `app/`: Source code for the Node.js Express application.
- `terraform/`: Infrastructure as Code configuration files.
- `.gitlab-ci.yml`: CI/CD pipeline definition.
- `Dockerfile`: Instructions for building the application container image.

## Prerequisites

- **AWS Account**: Active AWS account with programmatic access (Access Key ID and Secret Access Key).
- **Terraform**: Installed locally (v1.0+).
- **AWS CLI**: Installed and configured.
- **Docker**: Installed locally for development and testing.
- **GitLab Account**: For running the CI/CD pipeline.
- **S3 Bucket**: A unique S3 bucket for Terraform state storage.

## Local Development & Testing

Before deploying, verify the application locally:

1.  **Build the Docker Image**:
    ```bash
    docker build -t my-app .
    ```

2.  **Run the Container**:
    ```bash
    docker run -p 80:80 my-app
    ```

3.  **Verify Endpoints**:
    - Open [http://localhost/](http://localhost/) - Should return "Hello from AWS ECS!"
    - Open [http://localhost/health](http://localhost/health) - Should return "OK"

## AWS Credentials & Configuration

### Local Setup (for Terraform)
You need to configure the AWS CLI with a named profile or default credentials to allow Terraform to provision resources.

1.  **Run AWS Configure**:
    ```bash
    aws configure
    ```
2.  **Enter Credentials**:
    - **AWS Access Key ID**: `YOUR_ACCESS_KEY`
    - **AWS Secret Access Key**: `YOUR_SECRET_KEY`
    - **Default region name**: `us-east-1` (or your preferred region)
    - **Default output format**: `json`

### CI/CD Setup (GitLab)
For the pipeline to deploy to AWS, you must set these as CI/CD variables in GitLab:

1.  Go to **Settings > CI/CD > Variables**.
2.  Add:
    - `AWS_ACCESS_KEY_ID`: Your AWS Access Key.
    - `AWS_SECRET_ACCESS_KEY`: Your AWS Secret Key.
    - `AWS_REGION`: `us-east-1`.
    - `ECR_REPOSITORY_URL`: (Obtained after running `terraform apply`).

## Deployment Instructions

### 1. Infrastructure Provisioning (Terraform)

1.  **Configure Backend**:
    Edit `terraform/versions.tf` and update the `backend "s3"` block with your S3 bucket name.

2.  **Initialize & Apply**:
    ```bash
    cd terraform
    terraform init
    terraform plan
    terraform apply
    ```
    Type `yes` to confirm.

3.  **Note Outputs**:
    Copy the `ecr_repository_url` output for the GitLab variable configuration.

### 2. Triggering Deployment

- Push your changes to the `main` branch.
- The pipeline defined in `.gitlab-ci.yml` will automatically:
    - Build the Docker image.
    - Push it to ECR.
    - Deploy it to ECS.

## Verification

1.  **Access the Application**:
    - Find the **Public IP** of your running task in the AWS ECS Console (Cluster > Service > Tasks > Select Task).
    - Visit `http://<PUBLIC_IP>/`.

2.  **Clean Up**:
    To destroy the infrastructure and stop costs:
    ```bash
    cd terraform
    terraform destroy
    ```
