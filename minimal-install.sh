#!/bin/bash

# Install Istio with Chainguard images

echo "Installing Istio..."

# Use kind cluster
kubectl config use-context kind-istio-cluster

# Add helm repo
helm repo add istio https://istio-release.storage.googleapis.com/charts
helm repo update

# Create namespace
kubectl create namespace istio-system --dry-run=client -o yaml | kubectl apply -f -

# Install base
helm install istio-base istio/base -n istio-system --wait

# Install CNI
helm install istio-cni istio/cni -n istio-system -f minimal-cni-values.yaml --wait
./patch-service-accounts.sh

# Install istiod
helm install istiod istio/istiod -n istio-system -f minimal-istiod-values.yaml --wait
./patch-service-accounts.sh

# Install gateway
helm install istio-ingressgateway istio/gateway -n istio-system -f minimal-gateway-values.yaml --wait
./patch-service-accounts.sh

echo "Done!"
kubectl get pods -n istio-system
