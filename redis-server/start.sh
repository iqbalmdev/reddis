#!/bin/bash

# Redis Server Startup Script

echo "🚀 Starting Redis Server..."

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker first."
    exit 1
fi

# Check if .env file exists
if [ ! -f .env ]; then
    echo "📝 Creating .env file from example..."
    cp env.example .env
    echo "⚠️  Please edit .env file with your Redis password before running again."
    exit 1
fi

# Load environment variables
source .env

# Start Redis server
echo "🔧 Starting Redis with Docker Compose..."
docker-compose up -d

# Wait for Redis to be ready
echo "⏳ Waiting for Redis to be ready..."
sleep 5

# Check if Redis is running
if docker-compose ps | grep -q "Up"; then
    echo "✅ Redis server is running!"
    echo "📍 Connection details:"
    echo "   Host: localhost"
    echo "   Port: 6379"
    echo "   Password: ${REDIS_PASSWORD:-'None'}"
    echo ""
    echo "🔗 Connect with:"
    echo "   redis-cli -h localhost -p 6379"
    if [ ! -z "$REDIS_PASSWORD" ]; then
        echo "   redis-cli -h localhost -p 6379 -a $REDIS_PASSWORD"
    fi
    echo ""
    echo "📊 Check status:"
    echo "   docker-compose ps"
    echo "   docker-compose logs redis"
else
    echo "❌ Failed to start Redis server"
    echo "📋 Check logs:"
    echo "   docker-compose logs redis"
    exit 1
fi
