COMPOSE=docker-compose

.PHONY: up down restart ps logs validate reload urls k8s-create k8s-install-monitoring k8s-demo k8s-status k8s-delete

up:
	$(COMPOSE) up -d

down:
	$(COMPOSE) down

restart:
	$(COMPOSE) restart

ps:
	$(COMPOSE) ps

logs:
	$(COMPOSE) logs --tail=100

validate:
	$(COMPOSE) config >/dev/null
	docker run --rm --entrypoint promtool -v "$$(pwd)/prometheus:/etc/prometheus:ro" prom/prometheus:v2.52.0 check config /etc/prometheus/prometheus.yml
	docker run --rm --entrypoint promtool -v "$$(pwd)/prometheus/rules:/etc/prometheus/rules:ro" prom/prometheus:v2.52.0 check rules /etc/prometheus/rules/alerts.yml /etc/prometheus/rules/security.yml

reload:
	curl -X POST http://localhost:9090/-/reload

urls:
	@echo "Grafana:      http://localhost:3000  admin/admin"
	@echo "Prometheus:  http://localhost:9090"
	@echo "Alertmanager:http://localhost:9093"
	@echo "cAdvisor:    http://localhost:8080"
	@echo "node-exporter:http://localhost:9100/metrics"
	@echo "K8s Grafana:      http://localhost:3001  admin/admin"
	@echo "K8s Prometheus:   http://localhost:9091"
	@echo "K8s Alertmanager: http://localhost:9094"

k8s-create:
	kind create cluster --config k8s/kind-config.yaml

k8s-install-monitoring:
	helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
	helm repo update
	helm upgrade --install fxbc-monitoring prometheus-community/kube-prometheus-stack --namespace monitoring --create-namespace -f k8s/kube-prometheus-stack-values.yaml

k8s-demo:
	kubectl apply -f k8s/demo-apps.yaml

k8s-status:
	kubectl get nodes -o wide
	kubectl get pods -n monitoring -o wide
	kubectl get pods,svc,servicemonitor -n demo -o wide
	kubectl get svc -n monitoring -o wide

k8s-delete:
	kind delete cluster --name fxbc-k8s
