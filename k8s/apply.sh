#!/bin/bash
# k8s/apply.sh

echo "🚀 Deploying MyBlog App to Kubernetes..."

# Get the directory where the script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Apply in correct order
echo "📦 Creating namespace..."
kubectl apply -f "$SCRIPT_DIR/namespace.yml"

echo "🔐 Creating secrets..."
kubectl apply -f "$SCRIPT_DIR/secret.yml"

echo "💾 Creating persistent volume claim..."
kubectl apply -f "$SCRIPT_DIR/postgres-pvc.yml"

echo "🐘 Deploying PostgreSQL..."
kubectl apply -f "$SCRIPT_DIR/postgresql-deployment.yml"

echo "🌐 Creating PostgreSQL service..."
kubectl apply -f "$SCRIPT_DIR/postgres-service.yml"

echo "⏳ Waiting for PostgreSQL to be ready..."
kubectl wait --for=condition=available deployment/postgres -n myblog --timeout=300s

echo "🐍 Deploying Django app..."
kubectl apply -f "$SCRIPT_DIR/django-deployment.yml"

echo "🌐 Creating Django service..."
kubectl apply -f "$SCRIPT_DIR/django-service.yml"

echo "✅ Deployment complete!"
echo ""
echo "📊 Checking status:"
kubectl get all -n myblog

echo ""
echo "🌐 Access your app:"
kubectl get service myblog-service -n myblog