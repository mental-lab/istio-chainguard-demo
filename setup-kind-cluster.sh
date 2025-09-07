#!/bin/bash

# Create kind cluster for istio

echo "Creating kind cluster..."

# Create cluster
kind create cluster --name istio-cluster --config kind-config-istio.yaml

echo "Done!"
kubectl get nodes
