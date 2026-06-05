# Secure with Network Policies

This component applies fine-grained Kubernetes `NetworkPolicy` resources for Online Boutique.

On EKS, make sure your cluster uses a network policy implementation before enabling this component. Common options include the Amazon VPC CNI network policy feature or a CNI plugin such as Calico or Cilium.

## Enable the component

From the `kustomize/` directory:

```bash
kustomize edit add component components/network-policies
kubectl apply -k .
```
