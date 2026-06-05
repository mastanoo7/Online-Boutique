# Helm Chart for Online Boutique on EKS

Use this chart when your Online Boutique images are available in Amazon ECR.

## Deploy

```sh
export AWS_REGION=us-east-1
export AWS_ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
export ECR_REPOSITORY=${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/online-boutique

helm upgrade onlineboutique ./helm-chart \
  --install \
  --create-namespace \
  --namespace onlineboutique \
  --set images.repository=${ECR_REPOSITORY} \
  --set frontend.platform=aws
```

## Private Frontend

```sh
helm upgrade onlineboutique ./helm-chart \
  --install \
  --namespace onlineboutique \
  --set images.repository=${ECR_REPOSITORY} \
  --set frontend.platform=aws \
  --set frontend.externalService=false
```

For all configuration options, see [values.yaml](./values.yaml).
