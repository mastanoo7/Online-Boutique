# Deploy with Terraform on EKS

This repository no longer uses the Google DeployStack flow. Use the Terraform configuration in `/terraform` to create Amazon EKS infrastructure, then deploy the application with Skaffold and Amazon ECR.

## Deploy

```bash
cd terraform
terraform init
terraform apply
```

Then return to the repository root and deploy the app:

```bash
export AWS_REGION=us-east-1
export AWS_ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
export ECR_REGISTRY=${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com

skaffold run --default-repo=${ECR_REGISTRY}/online-boutique
```

See [Terraform instructions](/terraform/README.md) for the full setup.
