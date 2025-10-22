class ApplicationController < ActionController::API
  before_action :authenticate_user!, :check_rate_limit

  attr_reader :current_user, :token_type
  helper_method :current_user, :token_type

  private

  def check_rate_limit
    jti = rate_limit_identifier
    config = rate_limit_config

    unless RateLimiter.check(jti, **config)
      response.set_header("X-RateLimit-Limit", config[:limit])
      response.set_header("X-RateLimit-Remaining", RateLimiter.remaining(jti, limit: config[:limit]))

      render json: { errors: [ "Rate Limited" ] }, status: :too_many_requests
    end
  end

  def authenticate_user!
    payload = decoded_payload

    return unless payload

    @current_user = User.by_email_or_username(payload["email"]).first

    unless @current_user
      render_unauthorized("Invalid user")
    end
  end

  def rate_limit_identifier
    decoded_payload&.dig("jti") || request.remote_ip
  end

  def rate_limit_config
    if current_user
      { limit: 100, period: 60 }
    else
      { limit: 20, period: 60 }
    end
  end

  def decoded_payload
    @decoded_payload ||= begin
      token = extract_token
      return nil unless token

      payload = JWT.decode(
        token,
        AuthHelper::SECRET_KEY,
        true,
        algorithm: AuthHelper::ALGORITHM
      ).first

      # Check if token is revoked
      if TokenBlackListService.revoked?(payload["jti"])
        render_unauthorized("Token has been revoked")
        return nil
      end

      payload
    rescue JWT::ExpiredSignature
      render_unauthorized("Token expired")
      nil
    rescue JWT::DecodeError
      render_unauthorized("Invalid token")
      nil
    end
  end

  def extract_token
    auth_headers = request.headers["Authorization"]&.split(" ")
    @token_type = auth_headers.first
    auth_headers&.last
  end

  def render_unauthorized(message)
    render json: { errors: [ message ] }, status: :unauthorized
  end

  def render_errors(model, status: :unprocessable_entity)
    render json: { errors: model.errors.full_messages }, status: status
  end
end
