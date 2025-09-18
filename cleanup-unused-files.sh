#!/bin/bash

# Script to remove unused files from the original project
# This keeps only the Redis server components

echo "🧹 Cleaning up unused files..."

# Remove AI-related services
echo "Removing AI services..."
rm -rf backend-new/src/services/geminiService.js
rm -rf backend-new/src/services/pineconeService.js
rm -rf backend-new/src/services/pineconeEmbeddingsService.js
rm -rf backend-new/src/services/newsService.js
rm -rf backend-new/src/services/jinaService.js

# Remove AI-related routes
echo "Removing AI routes..."
rm -rf backend-new/src/routes/chat-rag.js
rm -rf backend-new/src/routes/chat-simple.js
rm -rf backend-new/src/routes/chat.js
rm -rf backend-new/src/routes/news.js
rm -rf backend-new/src/routes/documents.js

# Remove AI-related scripts
echo "Removing AI scripts..."
rm -rf backend-new/src/scripts/seed-news.js
rm -rf backend-new/src/scripts/upload-news-data-mock.js
rm -rf backend-new/src/scripts/upload-news-data.js
rm -rf backend-new/src/scripts/upload-qa-data.js

# Remove Docker files with AI components
echo "Removing AI Docker files..."
rm -rf backend-new/Dockerfile
rm -rf backend-new/Dockerfile.multi
rm -rf backend-new/supervisord.conf
rm -rf backend-new/start-with-redis.sh

# Remove documentation files (keep only essential ones)
echo "Removing documentation files..."
rm -rf API_TESTING_GUIDE.md
rm -rf APPLICATION_FLOW.md
rm -rf CODE_WALKTHROUGH.md
rm -rf COMPREHENSIVE_README.md
rm -rf COST_OPTIMIZATION.md
rm -rf DATA_FEEDING_GUIDE.md
rm -rf DEPLOYMENT_GUIDE.md
rm -rf FRONTEND_GUIDE.md
rm -rf QUICK_START_GUIDE.md
rm -rf REAL_TIME_RAG_GUIDE.md
rm -rf SETUP_GUIDE.md
rm -rf UPGRADE_README.md

# Remove frontend-related files
echo "Removing frontend files..."
rm -rf frontend-new/
rm -rf package.json
rm -rf package-lock.json

# Remove Docker compose files (keep only for reference)
echo "Removing Docker compose files..."
rm -rf docker-compose.yml
rm -rf docker-compose.production.yml

# Remove other unnecessary files
echo "Removing other files..."
rm -rf build-and-run.sh
rm -rf run-voicebot.sh
rm -rf start-services.sh
rm -rf test_upgrade.py
rm -rf env.docker
rm -rf env.template

echo "✅ Cleanup completed!"
echo ""
echo "📁 Remaining structure:"
echo "├── redis-server/          # New Redis-only server"
echo "├── backend-new/           # Original backend (cleaned)"
echo "└── README.md              # Original README"
echo ""
echo "🚀 To deploy the Redis server:"
echo "1. cd redis-server"
echo "2. npm install"
echo "3. Deploy to Render using render.yaml"
