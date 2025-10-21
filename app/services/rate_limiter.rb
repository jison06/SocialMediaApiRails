class RateLimiter
  NAMESPACE = "rate_limit"

  def self.check(identifier, limit: 100, period: 60)
    key = "#{NAMESPACE}:#{identifier}"
    now = Time.now.to_f
    window_start = now - period

    REDIS.zremrangebyscore(key, "-inf", window_start)

    current_count = REDIS.zcard(key)

    if current_count < limit
      REDIS.zadd(key, now, "#{now} - #{SecureRandom.hex(8)}")
      REDIS.expire(key, period)
      true
    else
      false
    end
  end


  def self.remaining(identifier, limit: 100)
    key = "#{NAMESPACE}:#{identifier}"
    current_count = REDIS.zcard(key)
    [ limit - current_count, 0 ].max
  end
end
