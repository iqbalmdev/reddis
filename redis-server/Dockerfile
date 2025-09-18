# Pure Redis Server
FROM redis:7-alpine

# Create a custom Redis configuration
COPY redis.conf /usr/local/etc/redis/redis.conf

# Expose Redis port
EXPOSE 6379

# Start Redis server with custom configuration
CMD ["redis-server", "/usr/local/etc/redis/redis.conf"]
