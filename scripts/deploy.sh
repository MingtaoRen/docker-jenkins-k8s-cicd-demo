#!/usr/bin/env bash
set -euo pipefail
namespace="${1:-ops-demo}"
kubectl create namespace "$namespace" --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -f k8s/
kubectl -n "$namespace" rollout status deployment/demo-web
