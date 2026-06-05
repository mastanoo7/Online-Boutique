# Use Online Boutique with Kustomize

This page contains instructions for deploying Online Boutique variations with [Kustomize](https://kustomize.io/). Variations are implemented as Kustomize components, so they can be composed together.

## Prerequisites

- A Kubernetes cluster. For Amazon EKS, follow the root [README](/README.md).
- `kubectl`
- Optional: the standalone `kustomize` binary if you prefer `kustomize edit`.

## Deploy Online Boutique with Kustomize

1. From the root folder of this repository, navigate to the `kustomize/` directory.

   ```bash
   cd kustomize/
   ```

1. Render the manifests without deploying them.

   ```bash
   kubectl kustomize .
   ```

1. Apply the default Kustomize configuration.

   ```bash
   kubectl apply -k .
   ```

1. Wait for all Pods to show `STATUS` of `Running`.

   ```bash
   kubectl get pods
   ```

1. Get the frontend load balancer hostname.

   ```bash
   kubectl get service frontend-external -o jsonpath='{.status.loadBalancer.ingress[0].hostname}'
   ```

   You may see `<pending>` while AWS provisions the load balancer.

## EKS-Friendly Variations

- [Change to the Cymbal Shops branding](components/cymbal-branding)
- [Integrate with Amazon ElastiCache for Redis](components/memorystore)
- [Secure with network policies](components/network-policies)
- [Update the container image registry](components/container-images-registry)
- [Update the container image tag](components/container-images-tag)
- [Add an image tag suffix](components/container-images-tag-suffix)
- [Do not expose the frontend publicly](components/non-public-frontend)
- [Set the frontend to manage only one shared session](components/single-shared-session)
- [Configure Istio service mesh resources](components/service-mesh-istio)
- [Deploy without the load generator](components/without-loadgenerator)

## Select Variations

Use `kustomize edit` from the `kustomize/` folder:

```bash
kustomize edit add component components/cymbal-branding
kustomize edit add component components/memorystore
```

Or edit `kustomize/kustomization.yaml` directly:

```yaml
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
- base
components:
- components/cymbal-branding
- components/memorystore
```

## Use Remote Kustomize Targets

Kustomize can reference public remote resources. Replace `your-org` with the repository owner for this fork:

```yaml
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
- github.com/your-org/microservices-demo/kustomize/base
components:
- github.com/your-org/microservices-demo/kustomize/components/cymbal-branding
- github.com/your-org/microservices-demo/kustomize/components/memorystore
```

Learn more about [Kustomize remote targets](https://github.com/kubernetes-sigs/kustomize/blob/master/examples/remoteBuild.md).
