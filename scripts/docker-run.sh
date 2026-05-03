#!/bin/bash

set -e

echo "🚀 Starting application with Docker Compose..."
docker-compose down -v
docker-compose up --build -d

echo "✅ Application is running"
echo "👉 Test: http://localhost:8080/health"