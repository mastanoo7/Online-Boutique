<!-- Copyright 2022 Google LLC

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License. -->

# Use Terraform to create Amazon EKS infrastructure

This Terraform configuration creates the AWS infrastructure for Online Boutique: VPC, private and public subnets, an EKS cluster, an EKS managed node group, and optional Amazon ElastiCache for Redis.

Application deployment is disabled by default. Build and push images to Amazon ECR with Skaffold or CodeBuild before deploying the Kubernetes workloads.

## Prerequisites

1. AWS account permissions for VPC, IAM, EKS, EC2, Elastic Load Balancing, and optional ElastiCache resources.
1. Local tools: `terraform`, `aws`, `kubectl`, `docker`, and `skaffold`.
1. AWS credentials configured for the target account.

## Create the EKS cluster

1. Move into the `terraform/` directory.

   ```bash
   cd microservices-demo/terraform
   ```

1. Optionally update `terraform.tfvars`.

   ```hcl
   aws_region         = "us-east-1"
   name               = "online-boutique"
   cluster_version    = "1.30"
   node_desired_size  = 3
   deploy_application = false
   ```

1. Optional: replace the in-cluster Redis cache with Amazon ElastiCache for Redis.

   ```hcl
   elasticache = true
   ```

1. Initialize and apply Terraform.

   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

## Build and deploy the application

From the repository root:

```bash
export AWS_REGION=us-east-1
export AWS_ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
export ECR_REGISTRY=${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com

for image in emailservice productcatalogservice recommendationservice shippingservice checkoutservice paymentservice currencyservice cartservice frontend adservice loadgenerator; do
  aws ecr describe-repositories --repository-names "online-boutique/${image}" --region ${AWS_REGION} >/dev/null 2>&1 \
    || aws ecr create-repository --repository-name "online-boutique/${image}" --region ${AWS_REGION} >/dev/null
done

aws ecr get-login-password --region ${AWS_REGION} \
  | docker login --username AWS --password-stdin ${ECR_REGISTRY}

skaffold run --default-repo=${ECR_REGISTRY}/online-boutique
```

If you want Terraform to apply manifests instead, set `deploy_application = true` only after `filepath_manifest` points to manifests that resolve to images available from ECR.

## Access the frontend

```bash
kubectl get service frontend-external -o jsonpath='{.status.loadBalancer.ingress[0].hostname}'
```

Visit `http://FRONTEND_HOSTNAME` in a browser.

## Clean up

```bash
terraform destroy
```
