## Purpose

The primary purpose of this fork is to demonstrate Online Boutique on Amazon EKS with:

- Amazon EKS
- Amazon ECR
- Optional Amazon ElastiCache for Redis
- Kubernetes-native deployment workflows with Skaffold, Kustomize, Helm, and Terraform

The application should remain useful to new Kubernetes users and should continue to run on local clusters such as Kind or Minikube for development.

### Why does the purpose matter?

We filter and prioritize repository changes based on the purpose above. Features that require cloud-specific services should stay opt-in, preferably as Kustomize components or clearly documented deployment options.
