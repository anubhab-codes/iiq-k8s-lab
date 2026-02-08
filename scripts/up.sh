#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="iiq"
IMAGE="iiq:local"
KIND_CLUSTER="${KIND_CLUSTER:-iiq85}"

echo "==> Apply namespace + MySQL"
kubectl apply -f k8s/00-namespace.yaml
kubectl apply -f k8s/01-mysql.yaml

echo "==> Wait for MySQL"
kubectl -n ${NAMESPACE} rollout status statefulset/mysql --timeout=300s

echo "==> Build IIQ image"
docker build -t ${IMAGE} -f docker/Dockerfile docker

echo "==> Load image into kind (if cluster exists: ${KIND_CLUSTER})"
if command -v kind >/dev/null 2>&1; then
  if kind get clusters 2>/dev/null | grep -q "^${KIND_CLUSTER}$"; then
    kind load docker-image ${IMAGE} --name ${KIND_CLUSTER}
  fi
fi

echo "==> Apply IIQ configs + deployments"
kubectl apply -f k8s/02-iiq-config-ui.yaml
kubectl apply -f k8s/03-iiq-config-task.yaml
kubectl apply -f k8s/04-iiq-ui.yaml
kubectl apply -f k8s/05-iiq-task.yaml

echo "==> Wait for IIQ UI rollout"
kubectl -n ${NAMESPACE} rollout status deploy/iiq-ui --timeout=600s

echo ""
echo "==> Pods:"
kubectl -n ${NAMESPACE} get pods -o wide

echo ""
echo "==> Access UI:"
echo "kubectl -n ${NAMESPACE} port-forward svc/iiq-ui 8080:8080"
echo "Then open: http://localhost:8080/identityiq"