#!/usr/bin/env bash
set -euo pipefail
kind create cluster --name flask-k8s || true
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/kind/deploy.yaml
echo "Wait for ingress controller pods to be Ready..."
kubectl wait --namespace ingress-nginx --for=condition=Ready pod --selector=app.kubernetes.io/component=controller --timeout=180s
