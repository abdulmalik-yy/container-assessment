#!/bin/bash

set -e

echo "🧹 Cleaning Kubernetes resources..."
kubectl delete namespace muchtodo --ignore-not-found

echo "🗑 Deleting Kind cluster..."
kind delete cluster --name muchtodo

echo "✅ Cleanup complete"