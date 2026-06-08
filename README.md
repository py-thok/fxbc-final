# FXBC Prometheus + Grafana monitoring stack

This repository contains a WSL-friendly monitoring stack for Docker and host
metrics. It includes Prometheus, Grafana, Alertmanager, node-exporter, cAdvisor,
static service discovery, Docker dynamic service discovery, alerting rules, and
provisioned Grafana dashboards.

## Start

```bash
docker-compose up -d
```

Open:

- Grafana: <http://localhost:3000>, login `admin` / `admin`
- Prometheus: <http://localhost:9090>
- Alertmanager: <http://localhost:9093>
- cAdvisor: <http://localhost:8080>
- node-exporter metrics: <http://localhost:9100/metrics>

## Validate

```bash
make validate
docker-compose ps
```

## Discovery

Prometheus uses static discovery for the core monitoring services:

- `prometheus:9090`
- `grafana:3000`
- `alertmanager:9093`
- `node-exporter:9100`
- `cadvisor:8080`

It also uses Docker dynamic service discovery. Any container can opt in by
adding labels:

```yaml
labels:
  prometheus.scrape: "true"
  prometheus.port: "8080"
  prometheus.path: "/metrics"
  service: "my-service"
```

## Metrics covered

- WSL/Linux node CPU, memory, disk, filesystem, and network metrics.
- Docker container CPU, memory, filesystem, and network metrics through cAdvisor.
- Prometheus, Grafana, and Alertmanager self metrics.
- Basic alert rules for down targets, high CPU, high memory, low disk space, and
  container resource pressure.

## Kubernetes

The WSL Kubernetes deployment uses `kind` and kube-prometheus-stack.

Installed versions:

- kubectl: `v1.36.1`
- kind: `v0.30.0`
- kind node image: `kindest/node:v1.34.0`
- Helm: `v3.21.0`
- kube-prometheus-stack chart: `86.2.0`

Installed access points:

- K8s Grafana: <http://localhost:3001>, login `admin` / `admin`
- K8s Prometheus: <http://localhost:9091>
- K8s Alertmanager: <http://localhost:9094>

Useful commands:

```bash
make k8s-status
make k8s-demo
helm list -n monitoring
kubectl get servicemonitors,prometheusrules -n monitoring
```

Demo business workloads:

- `sample-nginx`: ordinary web workload for Pod, Service, Deployment, and
  container resource monitoring.
- `sample-metrics-app`: Prometheus example app exposing `/metrics`, discovered
  by `ServiceMonitor`.
- Grafana dashboard: `FXBC K8s Demo Apps`.

## Stop

```bash
docker-compose down
```
