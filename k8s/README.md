# Kubernetes monitoring deployment notes

The Docker Compose stack in the repository is the runnable WSL deployment.
Use this directory when a local Kubernetes cluster is added later with `kind`,
`minikube`, or Docker Desktop Kubernetes.

Recommended local path:

```bash
kind create cluster --config k8s/kind-config.yaml
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
helm upgrade --install fxbc-monitoring prometheus-community/kube-prometheus-stack \
  --namespace monitoring \
  --create-namespace \
  -f k8s/kube-prometheus-stack-values.yaml
```

For a production-like Kubernetes deployment, prefer Helm's
`prometheus-community/kube-prometheus-stack` chart because it includes
Prometheus Operator, Alertmanager, Grafana, kube-state-metrics, node-exporter,
RBAC, ServiceMonitor/PodMonitor CRDs, and maintained dashboards.

WSL port mapping used by `k8s/kind-config.yaml`:

- Grafana: <http://localhost:3001>, login `admin` / `admin`
- Prometheus: <http://localhost:9091>
- Alertmanager: <http://localhost:9094>
