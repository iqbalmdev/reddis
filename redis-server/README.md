# Pure Redis Server

A minimal Redis server setup for deployment on Render or any container platform.

## 🚀 Quick Start

### Local Development

```bash
# Clone and navigate
cd redis-server

# Copy environment file
cp env.example .env

# Edit .env with your settings
# REDIS_PASSWORD=your_secure_password

# Start Redis server
docker-compose up -d

# Check if Redis is running
docker-compose ps

# Connect to Redis
redis-cli -h localhost -p 6379
```

### Production Deployment

#### Option 1: Render (Recommended)

1. **Create Redis Database on Render**:
   - Go to [Render Dashboard](https://dashboard.render.com)
   - Click "New +" → "Redis"
   - Choose a plan (Starter is sufficient)
   - Note the connection string

2. **Deploy**:
   - The Redis database will be automatically available
   - Use the connection string in your applications

#### Option 2: Docker

```bash
# Build and run
docker build -t redis-server .
docker run -d --name redis-server -p 6379:6379 redis-server

# Or with password
docker run -d --name redis-server -p 6379:6379 \
  -e REDIS_PASSWORD=your_password \
  redis-server
```

## 🔧 Configuration

### Redis Configuration (`redis.conf`)

- **Port**: 6379
- **Memory**: 256MB max (configurable)
- **Persistence**: RDB + AOF enabled
- **Security**: Password protection (optional)
- **Logging**: Notice level
- **Databases**: 16 available

### Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `REDIS_PASSWORD` | Redis password | None |
| `REDIS_PORT` | Redis port | 6379 |
| `REDIS_DB` | Default database | 0 |

## 📊 Redis Features

### Persistence
- **RDB**: Point-in-time snapshots
- **AOF**: Append-only file logging
- **Hybrid**: Both enabled for maximum durability

### Memory Management
- **Max Memory**: 256MB (configurable)
- **Eviction Policy**: allkeys-lru
- **Memory Optimization**: Enabled

### Security
- **Password Protection**: Optional
- **Protected Mode**: Disabled for container use
- **Network Binding**: 0.0.0.0 (all interfaces)

### Performance
- **TCP Keepalive**: 300 seconds
- **Slow Log**: 10ms threshold
- **Client Buffers**: Optimized limits

## 🔍 Monitoring

### Health Check
```bash
# Check if Redis is running
redis-cli ping

# Get Redis info
redis-cli info

# Monitor Redis commands
redis-cli monitor
```

### Docker Health Check
```bash
# Check container health
docker-compose ps

# View logs
docker-compose logs redis

# Check Redis status
docker exec redis-server redis-cli ping
```

## 🛠️ Usage Examples

### Basic Operations
```bash
# Connect to Redis
redis-cli -h localhost -p 6379

# Set a value
SET mykey "Hello Redis"

# Get a value
GET mykey

# Set with expiration
SETEX mykey 60 "Expires in 60 seconds"

# List all keys
KEYS *

# Delete a key
DEL mykey
```

### Session Management
```bash
# Store session data
HSET session:user123 name "John Doe" email "john@example.com"

# Get session data
HGETALL session:user123

# Set session expiration
EXPIRE session:user123 3600

# Check session TTL
TTL session:user123
```

### Caching
```bash
# Cache with expiration
SETEX cache:user:123 300 '{"name":"John","email":"john@example.com"}'

# Get cached data
GET cache:user:123

# Check if key exists
EXISTS cache:user:123
```

## 🚀 Render Deployment

### Step 1: Create Redis Database
1. Go to [Render Dashboard](https://dashboard.render.com)
2. Click "New +" → "Redis"
3. Choose "Starter" plan
4. Set a name (e.g., "my-redis-server")
5. Click "Create Database"

### Step 2: Get Connection Details
After creation, you'll get:
- **Internal URL**: `redis://redis-xxxxx:6379`
- **External URL**: `redis://redis-xxxxx:6379`
- **Password**: (if set)

### Step 3: Use in Your Applications
```javascript
// Node.js example
const redis = require('redis');
const client = redis.createClient({
  url: 'redis://redis-xxxxx:6379'
});

// Python example
import redis
r = redis.from_url('redis://redis-xxxxx:6379')
```

## 🔒 Security Best Practices

1. **Set a Strong Password**:
   ```bash
   # In redis.conf
   requirepass your_very_secure_password_here
   ```

2. **Use TLS in Production**:
   - Enable TLS in Redis configuration
   - Use `rediss://` URLs

3. **Network Security**:
   - Use VPC for private networks
   - Restrict access to specific IPs

4. **Regular Backups**:
   - Enable RDB snapshots
   - Monitor AOF files
   - Test restore procedures

## 📈 Performance Tuning

### Memory Optimization
```bash
# Increase memory limit
maxmemory 512mb

# Adjust eviction policy
maxmemory-policy allkeys-lru
```

### Persistence Tuning
```bash
# Adjust save frequency
save 900 1
save 300 10
save 60 10000

# AOF settings
appendfsync everysec
```

## 🐛 Troubleshooting

### Common Issues

1. **Connection Refused**:
   ```bash
   # Check if Redis is running
   docker-compose ps
   
   # Check logs
   docker-compose logs redis
   ```

2. **Authentication Failed**:
   ```bash
   # Check password in redis.conf
   # Or connect with password
   redis-cli -a your_password
   ```

3. **Memory Issues**:
   ```bash
   # Check memory usage
   redis-cli info memory
   
   # Check max memory setting
   redis-cli config get maxmemory
   ```

### Debug Mode
```bash
# Enable debug logging
# In redis.conf
loglevel debug

# Restart Redis
docker-compose restart redis
```

## 📄 License

MIT License - see LICENSE file for details.

## 🎯 Summary

This is a **pure Redis server** - no web API, no Express, no additional services. Just Redis running in a container, ready for:

- Session storage
- Caching
- Message queuing
- Real-time data
- Any Redis use case

Perfect for deployment on Render or any container platform!
