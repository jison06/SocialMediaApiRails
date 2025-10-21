require "redis"

host = Rails.application.credentials.redis.host
port = Rails.application.credentials.redis.port
REDIS = Redis.new(host: host, port: port)
