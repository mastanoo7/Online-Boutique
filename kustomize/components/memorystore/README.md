# Integrate Online Boutique with Amazon ElastiCache for Redis

By default, `cartservice` stores cart data in an in-cluster Redis database. On EKS, you can replace that Redis Deployment with Amazon ElastiCache for Redis.

## Provision ElastiCache with Terraform

The Terraform configuration in `/terraform` can provision ElastiCache alongside the EKS cluster:

```hcl
elasticache = true
```

When `elasticache` is enabled, Terraform updates this component with the ElastiCache endpoint, adds the component to the top-level Kustomize deployment, and removes the in-cluster `redis-cart` Deployment and Service.

## Use this component manually

From the `kustomize/` folder at the root of this repository, add the component:

```bash
kustomize edit add component components/memorystore
```

Update the placeholder with your Redis endpoint:

```bash
REDIS_ENDPOINT="<elasticache-primary-endpoint>:6379"
sed -i "s/REDIS_CONNECTION_STRING/${REDIS_ENDPOINT}/g" components/memorystore/kustomization.yaml
```

Render or deploy the manifests:

```bash
kubectl kustomize .
kubectl apply -k .
```
