require "date"

class AuthHelper
  SECRET_KEY = Rails.application.credentials.secret_key_base || ENV["SECRET_KEY_BASE"]
  ALGORITHM = "HS256"
  ACCESS_TOKEN_EXPIRATION = 30.minutes

  def self.encode(user)
    jti = SecureRandom.uuid
    exp = calculate_expiration

    payload = {
      user_id: user.id,
      email: user.email,
      username: user.username,
      jti: jti,
      exp: exp
    }

    token = JWT.encode(payload, SECRET_KEY, ALGORITHM)

    {
      token: token,
      expires_at: exp,
      expires_in: ACCESS_TOKEN_EXPIRATION.to_i
    }
  end

  private

  def self.calculate_expiration
    ACCESS_TOKEN_EXPIRATION.from_now.to_i
  end
end
