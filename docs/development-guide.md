# Development Guide

This doc explains how to build and run Online Boutique with `skaffold`.

## Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop)
- [kubectl](https://kubernetes.io/docs/tasks/tools/)
- [skaffold 2.0.2+](https://skaffold.dev/docs/install/)
- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)
- [eksctl](https://eksctl.io/installation/)
- AWS credentials configured for the target account
- Minikube or Kind for local-only development

## Option 1: Amazon EKS

1. Create an EKS cluster and make sure `kubectl` points to it.

   ```sh
   export AWS_REGION=us-east-1

   eksctl create cluster \
     --name online-boutique-dev \
     --region ${AWS_REGION} \
     --nodes 3 \
     --node-type t3.large

   kubectl get nodes
   ```

1. Create ECR repositories for the images Skaffold builds.

   ```sh
   export AWS_ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
   export ECR_REGISTRY=${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com

   for image in emailservice productcatalogservice recommendationservice shippingservice checkoutservice paymentservice currencyservice cartservice frontend adservice loadgenerator; do
     aws ecr describe-repositories --repository-names "online-boutique/${image}" --region ${AWS_REGION} >/dev/null 2>&1 \
       || aws ecr create-repository --repository-name "online-boutique/${image}" --region ${AWS_REGION} >/dev/null
   done
   ```

1. Log Docker in to ECR.

   ```sh
   aws ecr get-login-password --region ${AWS_REGION} \
     | docker login --username AWS --password-stdin ${ECR_REGISTRY}
   ```

1. Build, push, and deploy.

   ```sh
   skaffold run --default-repo=${ECR_REGISTRY}/online-boutique
   ```

   This command builds the container images, pushes them to ECR, and applies the Kubernetes manifests.

1. Find the frontend load balancer hostname.

   ```sh
   kubectl get service frontend-external -o jsonpath='{.status.loadBalancer.ingress[0].hostname}'
   ```

## Option 2: Local Cluster

1. Launch a local Kubernetes cluster with one of the following tools.

   For Minikube:

   ```sh
   minikube start --cpus=4 --memory 4096 --disk-size 32g
   ```

   For Kind:

   ```sh
   kind create cluster
   ```

1. Run `kubectl get nodes` to verify that you are connected to the cluster.

1. Run `skaffold run`. The first build can take about 20 minutes.

1. Run `kubectl get pods` to verify the Pods are ready.

1. Forward a port to the frontend.

   ```sh
   kubectl port-forward deployment/frontend 8080:8080
   ```

1. Navigate to `http://localhost:8080`.

## Adding a New Microservice

See the [Adding a new microservice](adding-new-microservice.md) guide.

## Cleanup

If you deployed with `skaffold run`, run:

```sh
skaffold delete
```

If you created an EKS development cluster, delete it when you are done:

```sh
eksctl delete cluster --name online-boutique-dev --region ${AWS_REGION}
```
