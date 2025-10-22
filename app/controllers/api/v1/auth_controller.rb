class Api::V1::AuthController < ApplicationController
  skip_before_action :authenticate_user!, :check_rate_limit, only: %i[register login refresh]
  def register
    @user = User.create(auth_params)
    if @user.valid?
      head :no_content
    else
      render :errors, status: :unprocessable_entity
    end
  end

  def login
    @user = User.by_email_or_username(auth_params[:login])&.first

    unless @user
      render json: { errors: [ "User does not exist" ] }, status: :not_found
      return
    end

    @authenticated = @user.authenticate(auth_params[:password])
    if @authenticated
      data = AuthHelper.encode(@user)
      @token = data[:token]
      @expires_in = data[:expires_in]
    else
      @user = User.new
      @user.errors.add(:base, "Invalid email/username or password")
      render :errors, status: :unauthorized
    end
  end

  def refresh
  end

  def logout
    token = request.headers["Authorization"].split(" ").last
    if token
      begin
        payload = JWT.decode(token, AuthHelper::SECRET_KEY, true, algorithm: AuthHelper::ALGORITHM).first

        TokenBlackListService.revoke(payload["jti"], payload["exp"])
        render json: { message: [ "Successsfully logged out" ] }, status: :ok
      rescue JWT::DecodeError
        render json: { errors: [ "Invalid token" ] }, status: :unauthorized
      end
    else
      head :no_content
    end
  end

  def me
    puts current_user
  end

  private

  def auth_params
    params.require(:auth).permit(%i[login username email password])
  end
end
