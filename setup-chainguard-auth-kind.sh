#!/bin/bash

# Setup auth for chainguard images

echo "Setting up auth..."

# Get creds
CREDS=$(echo "cgr.dev" | docker-credential-cgr get)
USER=$(echo "$CREDS" | jq -r '.Username')
PASS=$(echo "$CREDS" | jq -r '.Secret')

# Use kind cluster
kubectl config use-context kind-istio-cluster

# Create namespace first
kubectl create namespace istio-system --dry-run=client -o yaml | kubectl apply -f -

# Create secret
kubectl create secret docker-registry cgr-registry-secret \
  --docker-server=cgr.dev \
  --docker-username="$USER" \
  --docker-password="$PASS" \
  -n istio-system --dry-run=client -o yaml | kubectl apply -f -

# Patch all service accounts (some might not exist yet)
kubectl patch serviceaccount default -n istio-system -p '{"imagePullSecrets": [{"name": "cgr-registry-secret"}]}' || true
kubectl patch serviceaccount istio-cni -n istio-system -p '{"imagePullSecrets": [{"name": "cgr-registry-secret"}]}' || true
kubectl patch serviceaccount istiod -n istio-system -p '{"imagePullSecrets": [{"name": "cgr-registry-secret"}]}' || true

echo "Done!"



