## Product Requirements

Every change made to this repository should:

1. Preserve the golden user journey for Kubernetes beginners.
1. Preserve the simplicity of demos.
1. Preserve the simplicity of the Amazon EKS quickstart.

These requirements apply to the default deployment of Online Boutique. Changes that add cloud-specific services should be opt-in, ideally as Kustomize components, Helm values, or Terraform variables.

### 1. Preserve the Golden User Journey

The following statement should remain true:

> A user can deploy Online Boutique's default configuration on a Kind cluster.

This keeps Online Boutique useful to developers who are new to Kubernetes and want a low-cost local path before using EKS.

### 2. Preserve the Simplicity of Demos

The primary demo journey is:

1. Visit Online Boutique in a web browser.
1. Select an item from the homepage and add it to the cart.
1. Use the pre-populated checkout form.
1. Complete the order.

### 3. Preserve the Simplicity of the EKS Quickstart

New changes should not add unnecessary steps to the main EKS quickstart. Extensions such as managed Redis, service mesh, or private frontend exposure should remain opt-in.
