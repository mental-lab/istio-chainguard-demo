# Istio with Chainguard Images

Install Istio using Chainguard images.

## Setup

```bash
# Create cluster
./setup-kind-cluster.sh

# Setup auth
./setup-chainguard-auth-kind.sh

# Install istio
./minimal-install.sh
```

## Check it works

```bash
kubectl get pods -n istio-system
```
