# Redis Server Migration Guide

This document outlines the transformation of the original AI chatbot application into a Redis-only server optimized for deployment on Render.

## 🔄 What Was Changed

### Removed Components (AI-Related)
- **AI Services**: Gemini, Pinecone, OpenAI embeddings
- **RAG Pipeline**: Vector search, embeddings, context building
- **News Service**: RSS feeds, article ingestion
- **Chat Routes**: Complex AI chat functionality
- **Document Routes**: Document processing
- **Dependencies**: All AI-related npm packages

### Kept Components (Redis-Related)
- **Redis Service**: Core Redis functionality
- **Session Management**: Redis-based session storage
- **Health Check**: Simplified for Redis only
- **Express Server**: Basic API framework

## 📁 New Project Structure

```
redis-server/
├── src/
│   ├── app.js                    # Main Express application
│   ├── config/
│   │   └── index.js             # Redis configuration
│   ├── services/
│   │   ├── index.js             # Service initialization
│   │   └── redisService.js      # Redis operations
│   ├── routes/
│   │   ├── health.js            # Health check endpoints
│   │   ├── session.js           # Session management
│   │   └── cache.js             # Cache operations
│   └── middleware/
│       ├── errorHandler.js      # Error handling
│       └── requestLogger.js     # Request logging
├── package.json                 # Dependencies (Redis-only)
├── Dockerfile                   # Container configuration
├── render.yaml                  # Render deployment config
├── env.example                  # Environment variables
└── README.md                    # Documentation
```

## 🚀 Deployment Options

### Option 1: Render (Recommended)

1. **Connect Repository**
   - Go to [Render Dashboard](https://dashboard.render.com)
   - Create new Web Service
   - Connect your Git repository
   - Select the `redis-server` folder

2. **Add Redis Database**
   - Create new Redis database
   - Choose Starter plan
   - Note the connection string

3. **Configure Environment**
   - `NODE_ENV`: `production`
   - `REDIS_URL`: (from Redis database)

4. **Deploy**
   - Build Command: `npm install`
   - Start Command: `npm start`
   - Health Check: `/api/health`

### Option 2: Docker

```bash
# Build image
docker build -t redis-server .

# Run container
docker run -p 3000:3000 \
  -e REDIS_URL=redis://your-redis-host:6379/0 \
  redis-server
```

### Option 3: Local Development

```bash
cd redis-server
npm install
cp env.example .env
# Edit .env with your Redis configuration
npm run dev
```

## 📊 API Endpoints

### Health Check
- `GET /api/health` - System health with Redis status
- `GET /api/health/ready` - Readiness probe
- `GET /api/health/live` - Liveness probe

### Session Management
- `POST /api/session` - Create new session
- `GET /api/session/:id` - Get session data
- `POST /api/session/:id/message` - Add message
- `GET /api/session/:id/history` - Get message history
- `DELETE /api/session/:id` - Clear session

### Cache Operations
- `POST /api/cache` - Set cache value
- `GET /api/cache/:key` - Get cache value
- `DELETE /api/cache/:key` - Delete cache value
- `GET /api/cache/keys` - List cache keys

## 🔧 Configuration

### Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `NODE_ENV` | Environment mode | `development` |
| `PORT` | Server port | `3000` |
| `REDIS_URL` | Redis connection URL | `redis://localhost:6379/0` |
| `SESSION_TTL` | Session TTL (seconds) | `3600` |
| `SESSION_MAX_MESSAGES` | Max messages per session | `100` |

### Redis Configuration

The server supports both URL-based and individual parameter configuration:

```bash
# Production (Render, Heroku, etc.)
REDIS_URL=redis://username:password@host:port/db

# Local development
REDIS_HOST=localhost
REDIS_PORT=6379
REDIS_PASSWORD=
REDIS_DB=0
```

## 🧹 Cleanup Process

To remove unused files from the original project:

```bash
# Run the cleanup script
./cleanup-unused-files.sh
```

This will remove:
- All AI-related services and routes
- Frontend components
- Documentation files
- Docker compose files
- Unused scripts

## 📈 Benefits of Redis-Only Server

1. **Simplified Architecture**: Focus on Redis operations only
2. **Reduced Dependencies**: Minimal npm packages
3. **Better Performance**: No AI processing overhead
4. **Lower Costs**: No AI API costs
5. **Easier Maintenance**: Simpler codebase
6. **Scalable**: Redis handles high concurrency well

## 🔍 Monitoring

### Health Check Response
```json
{
  "status": "healthy",
  "timestamp": "2024-01-01T10:00:00Z",
  "uptime": 123.45,
  "services": {
    "redis": {
      "status": "healthy",
      "connected": true
    }
  }
}
```

### API Documentation
Visit `/api/docs` for complete API documentation.

## 🛠️ Development

### Available Scripts
- `npm start` - Start production server
- `npm run dev` - Start development server
- `npm test` - Run tests

### Testing the Server

```bash
# Health check
curl http://localhost:3000/api/health

# Create session
curl -X POST http://localhost:3000/api/session

# Add message
curl -X POST http://localhost:3000/api/session/SESSION_ID/message \
  -H "Content-Type: application/json" \
  -d '{"role": "user", "content": "Hello!"}'

# Set cache value
curl -X POST http://localhost:3000/api/cache \
  -H "Content-Type: application/json" \
  -d '{"key": "test", "value": "Hello Redis!"}'
```

## 🚨 Important Notes

1. **Redis Dependency**: The server requires a Redis instance to function
2. **No AI Features**: This is purely a Redis server - no AI capabilities
3. **Session Storage**: Sessions are stored in Redis with TTL
4. **Rate Limiting**: 1000 requests per 15 minutes per IP
5. **Security**: Includes CORS, Helmet, and input validation

## 📞 Support

For issues or questions:
1. Check the health endpoint: `/api/health`
2. Review logs for Redis connection errors
3. Verify environment variables
4. Test Redis connectivity manually

## 🎯 Next Steps

1. Deploy to Render using the provided configuration
2. Set up monitoring and alerting
3. Configure backup strategies for Redis
4. Implement additional Redis operations as needed
5. Add authentication if required

This Redis server provides a solid foundation for session management and caching, optimized for cloud deployment and easy maintenance.
