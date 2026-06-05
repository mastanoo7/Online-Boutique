# EKS Tutorial

This tutorial shows how to deploy Online Boutique to Amazon EKS.

## Prerequisites

- AWS account credentials
- `aws`
- `eksctl`
- `kubectl`
- `docker`
- `skaffold`

## Create the cluster

```bash
export AWS_REGION=us-east-1

eksctl create cluster \
  --name online-boutique \
  --region ${AWS_REGION} \
  --nodes 3 \
  --node-type t3.large
```

## Build and deploy

```bash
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

## Open the frontend

```bash
kubectl get service frontend-external -o jsonpath='{.status.loadBalancer.ingress[0].hostname}'
```

## Clean up

```bash
eksctl delete cluster --name online-boutique --region ${AWS_REGION}
```
