#!/bin/bash

set -e

CLUSTER_NAME=muchtodo

echo "🚀 Creating Kind cluster..."
kind create cluster --name $CLUSTER_NAME --config kind-config.yaml || true

echo "📦 Loading Docker image into Kind..."
kind load docker-image muchtodo-backend:latest --name $CLUSTER_NAME

echo "📡 Deploying to Kubernetes..."
kubectl apply -R -f kubernetes/

echo "⏳ Waiting for pods..."
kubectl wait --for=condition=ready pod --all -n muchtodo --timeout=120s

echo "✅ Deployment complete!"

echo "🌐 Access app:"
echo "http://localhost:30007/health"