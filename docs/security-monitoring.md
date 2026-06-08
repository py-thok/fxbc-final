# Docker and Kubernetes security monitoring

This WSL deployment focuses on metrics-based security monitoring. It is not a
replacement for runtime threat detection, but it gives the assignment a concrete
base for Docker/Kubernetes security observability.

## Docker monitoring in this stack

- Prometheus uses Docker service discovery through `/var/run/docker.sock`.
- cAdvisor collects container CPU, memory, filesystem, network, and OOM metrics.
- Alertmanager receives alerts from Prometheus.
- Grafana shows host and container behavior for investigation.

Security-relevant alert examples are in `prometheus/rules/security.yml`:

- container OOM events
- dynamically discovered metrics targets going down
- expected monitoring containers disappearing from cAdvisor metrics

## Kubernetes monitoring direction

For Kubernetes, collect security and state signals from:

- kubelet/cAdvisor metrics for pod and container runtime behavior
- kube-state-metrics for deployment, pod, namespace, daemonset, job, and node
  state
- Kubernetes audit logs for API access and privilege-sensitive actions
- Prometheus Operator `ServiceMonitor` and `PodMonitor` resources for dynamic
  discovery
- Alertmanager for notification routing and suppression

Security checks to add in a real cluster:

- privileged pods
- hostPath mounts
- hostNetwork/hostPID/hostIPC usage
- pods running as root
- failed or crash-looping pods
- excessive restarts
- unexpected service exposure
- RBAC bindings to `cluster-admin`

## Runtime security tools

For deeper runtime security research:

- Trivy: image and filesystem vulnerability scanning
- kube-bench: CIS Kubernetes benchmark checks
- kube-hunter: Kubernetes attack-surface discovery in controlled labs
- Falco: runtime syscall behavior detection

Falco and eBPF-based tools may be limited inside WSL2 compared with a normal
Linux host, so use them as research/demo tools here and validate production
behavior on a native Linux node.
