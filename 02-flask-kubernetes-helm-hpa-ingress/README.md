# Flask on Kubernetes: Helm + Ingress + HPA (Interview-Strong)

This repo shows how to run a Flask API on Kubernetes using:
- **Docker** image
- **Helm chart** for deploy
- **Ingress (NGINX)** for routing
- **HPA** for autoscaling
- Liveness/Readiness probes + resource requests/limits

Targets:
- Local: **kind** or **minikube** (recommended)
- Optional: EKS (same manifests)

## Quick Start (kind)
1) Create cluster
```bash
kind create cluster --name flask-k8s
```

2) Install NGINX Ingress
```bash
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/kind/deploy.yaml
```

3) Build and load image
```bash
docker build -t flask-k8s:local .
kind load docker-image flask-k8s:local --name flask-k8s
```

4) Install Helm chart
```bash
helm upgrade --install flask-api ./helm/flask-api \
  --set image.repository=flask-k8s \
  --set image.tag=local
```

5) Test
```bash
curl -s http://localhost/health
```

## What's included
- `helm/flask-api/` Helm chart
- `k8s/` raw YAML examples (optional)
- `scripts/` helpers
- `app/` Flask API + tests

## Interview notes
- Helm release strategy
- Probes for safe deployments
- HPA concept (CPU-based)
- ConfigMaps/Secrets patterns (example included)

---

**Author:** Manthan Panchal  
**GitHub:** https://github.com/manthannovember95-pixel
