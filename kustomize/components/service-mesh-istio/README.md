# Configure Istio Service Mesh Resources

This component adds Istio resources for the Online Boutique frontend. It is compatible with EKS clusters where Istio is installed with `istioctl`, Helm, or another EKS-supported Istio installation method.

## Prerequisites

- An EKS cluster
- Istio installed in the cluster
- The namespace that runs Online Boutique labeled for sidecar injection

Example:

```bash
istioctl install --set profile=demo -y
kubectl label namespace default istio-injection=enabled
```

## Enable the component

From the `kustomize/` directory:

```bash
kustomize edit add component components/service-mesh-istio
kubectl apply -k .
```

If you deploy into a non-default namespace, label that namespace for injection before applying Online Boutique.
