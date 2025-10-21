class TokenBlackListService
  NAMESPACE = "revoked_tokens"

  def self.revoke(jti, exp)
    ttl = exp - Time.now.to_i
    return if ttl <= 0

    REDIS.setex("#{NAMESPACE}:#{jti}", ttl, 1)
  end

  def self.revoked?(jti)
    REDIS.exists?("#{NAMESPACE}:#{jti}")
  end
end
