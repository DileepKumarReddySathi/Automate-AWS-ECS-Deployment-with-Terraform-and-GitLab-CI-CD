# AWS ECS Deployment with Terraform and GitHub

This project creates a full CI/CD pipeline for a Node.js application on AWS. It uses **Terraform** to build the infrastructure (ECS, ECR, VPC, etc.) and **GitHub Actions** to build and deploy the application.

## 🚀 Prerequisites

Before you start, ensure you have the following installed and configured:

1.  **AWS CLI**: [Install](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) and run `aws configure`.
2.  **Terraform**: [Install](https://developer.hashicorp.com/terraform/downloads) (v1.0+).
3.  **Docker**: [Install](https://docs.docker.com/get-docker/) (Desktop/Engine) and ensure it is running.
4.  **Git**: [Install](https://git-scm.com/downloads).
5.  **GitHub Account**: For hosting code and running the pipeline.
6.  **AWS Account**: With permissions to create S3 buckets, DynamoDB tables, VPCs, ECS clusters, and ECR repos.

---

## 🛠️ Step 1: Initial Setup

1.  **Clone/Open** this repository on your local machine.
2.  **Update `terraform/versions.tf`**:
    *   Open `terraform/versions.tf`.
    *   Choose unique names for your state bucket and lock table.
    *   Example:
        ```hcl
        bucket         = "my-unique-name-terraform-state-99"
        dynamodb_table = "top-secret-terraform-lock"
        ```

3.  **Verify Application Locally** (Optional but recommended):
    ```bash
    docker build -t test-app .
    docker run -p 80:80 test-app
    # Open http://localhost/ in browser
    ```

---

## 📦 Step 2: Create Manual Prerequisites (CRITICAL)

Terraform needs a place to store its "save file" (state) before it can run. You must create this **manually** in AWS.

1.  **Create S3 Bucket** (Use the EXACT name you put in `versions.tf`):
    ```bash
    aws s3 mb s3://<YOUR_BUCKET_NAME> --region us-east-1
    ```

2.  **Create DynamoDB Table** (Use the EXACT name from `versions.tf`):
    ```bash
    aws dynamodb create-table \
        --table-name <YOUR_TABLE_NAME> \
        --attribute-definitions AttributeName=LockID,AttributeType=S \
        --key-schema AttributeName=LockID,KeyType=HASH \
        --provisioned-throughput ReadCapacityUnits=5,WriteCapacityUnits=5 \
        --region us-east-1
    ```

---

## 🏗️ Step 3: Provision Infrastructure with Terraform

Now Terraform can create the ECS Cluster, ECR Repo, networking, etc.

1.  **Navigate to directory**:
    ```bash
    cd terraform
    ```
2.  **Initialize**:
    ```bash
    terraform init
    ```
    *Success Message: "Terraform has been successfully initialized!"*
3.  **Apply**:
    ```bash
    terraform apply
    ```
    *   Review the plan.
    *   Type `yes` and hit Enter.
    *   Wait for 2-5 minutes.
4.  **Save the Output**:
    After it finishes, copy the `ecr_repository_url` printed in the terminal.

---

## ⚙️ Step 4: Configure GitHub Actions

1.  Push this code to your **GitHub Repository**.
2.  Go to your Repository **Settings** > **Secrets and variables** > **Actions**.
3.  Click **New repository secret**.
4.  Add these two secrets:
    *   **Name**: `AWS_ACCESS_KEY_ID`
        *   **Value**: Your AWS Access Key (starts with AKIA...)
    *   **Name**: `AWS_SECRET_ACCESS_KEY`
        *   **Value**: Your AWS Secret Key
5.  *Note: Region and Cluster names are configured in `.github/workflows/main.yml`. Default is `us-east-1`.*

---

## 🚀 Step 5: Deploy

1.  Make a change to the code (or just push the initial commit).
2.  Go to the **Actions** tab in GitHub.
3.  You will see a workflow running.
4.  It will:
    *   Check out code.
    *   Login to AWS ECR.
    *   Build Docker Image.
    *   Push Image to ECR.
    *   Update ECS Service.

---

## ✅ Step 6: Verify Deployment

1.  Go to the **AWS ECS Console** > **Clusters** > `ecs-demo-app-cluster`.
2.  Click **Services** > `ecs-demo-app-service`.
3.  Click the **Tasks** tab.
4.  Click on the **Task ID** of the *Running* task.
5.  Find the **Public IP** under the "Network" section.
6.  Open `http://<PUBLIC_IP>/` in your browser.
    *   You should see: "Hello from AWS ECS!"

---

## 🧹 Cleanup (Save Money)

When you are done, destroy the resources to avoid AWS charges:

1.  **Destroy Infrastructure**:
    ```bash
    cd terraform
    terraform destroy
    ```
    *(Type `yes`)*

2.  **Delete Manual Resources**:
    ```bash
    aws s3 rb s3://<YOUR_BUCKET_NAME> --force
    aws dynamodb delete-table --table-name <YOUR_TABLE_NAME>
    ```
