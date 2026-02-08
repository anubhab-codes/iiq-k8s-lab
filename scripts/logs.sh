#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="iiq"
TARGET="${1:-ui}"

case "${TARGET}" in
  ui)
    POD=$(kubectl -n ${NAMESPACE} get pods -l app=iiq,role=ui -o jsonpath='{.items[0].metadata.name}')
    echo "==> Tailing UI pod: ${POD}"
    kubectl -n ${NAMESPACE} logs -f "${POD}"
    ;;
  task)
    POD=$(kubectl -n ${NAMESPACE} get pods -l app=iiq,role=task -o jsonpath='{.items[0].metadata.name}')
    echo "==> Tailing TASK pod: ${POD}"
    kubectl -n ${NAMESPACE} logs -f "${POD}"
    ;;
  mysql)
    POD=$(kubectl -n ${NAMESPACE} get pods -l app=mysql -o jsonpath='{.items[0].metadata.name}')
    echo "==> Tailing MYSQL pod: ${POD}"
    kubectl -n ${NAMESPACE} logs -f "${POD}"
    ;;
  *)
    echo "Usage: $0 {ui|task|mysql}"
    exit 1
    ;;
esac