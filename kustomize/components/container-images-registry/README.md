# Update the Container Registry for Online Boutique

Use this component when the Online Boutique images live in a private registry such as Amazon ECR.

## Change the default container registry via Kustomize

From the `kustomize/` folder:

```bash
AWS_REGION=us-east-1
AWS_ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
REGISTRY="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/online-boutique"

sed -i "s|CONTAINER_IMAGES_REGISTRY|${REGISTRY}|g" components/container-images-registry/kustomization.yaml
kustomize edit add component components/container-images-registry
```

This component updates the `image:` fields in all Online Boutique Deployments.

You can render or deploy the result:

```bash
kubectl kustomize .
kubectl apply -k .
```
