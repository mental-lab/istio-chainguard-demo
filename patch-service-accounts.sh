#!/bin/bash

# Patch istio service accounts with image pull secrets

echo "Patching service accounts..."

# Wait for service accounts to be created
sleep 5

# Patch all istio service accounts
kubectl patch serviceaccount default -n istio-system -p '{"imagePullSecrets": [{"name": "cgr-registry-secret"}]}' || true
kubectl patch serviceaccount istio-cni -n istio-system -p '{"imagePullSecrets": [{"name": "cgr-registry-secret"}]}' || true
kubectl patch serviceaccount istiod -n istio-system -p '{"imagePullSecrets": [{"name": "cgr-registry-secret"}]}' || true
kubectl patch serviceaccount istio-ingressgateway -n istio-system -p '{"imagePullSecrets": [{"name": "cgr-registry-secret"}]}' || true

echo "Done!"
