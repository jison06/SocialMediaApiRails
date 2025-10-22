class Api::V1::UsersController < ApplicationController
  def index
    current_user
  end

  def show
    user
  end

  def followers
    @followers = user.followers
  end

  def following
    @following = user.following
  end

  def follow
    if current_user == user
      render json: { "error": [ "User cannot follow themselves" ] }, status: :internal_server_error
    elsif current_user.follow(user)
      render json: { message: "Followed successfully" }, status: :ok
    else
      render json: { "error": [ "Failed to follow user" ] }, status: :unprocessable_entity
    end
  end

  def unfollow
    if current_user == user
      render json: { "error": [ "User cannot unfollow themselves" ] }, status: :internal_server_error
    elsif current_user.unfollow(user)
      render json: { message: "Unfollowed successfully" }, status: :ok
    else
      render json: { "error": [ "Failed to unfollow user" ] }, status: :unprocessable_entity
    end
  end

  def block
    if current_user == user
      render json: { "error": [ "User cannot block themselves" ] }, status: :internal_server_error
    elsif current_user.block(user)
      render json: { message: "Blocked user successfully" }, status: :ok
    else
      render json: { "error": [ "Failed to block user" ] }, status: :unprocessable_entity
    end
  end

  def unblock
    if current_user == user
      render json: { "error": [ "User cannot unblock themselves" ] }, status: :internal_server_error
    elsif current_user.unblock(user)
      render json: { message: "Unblocked user successfully" }, status: :ok
    else
      render json: { "error": [ "Failed to unblock user" ] }, status: :unprocessable_entity
    end
  end

  private

  def user
    @user ||= User.find_by(id: params[:id])
  end

  def user_params
    params.require(:users).permit(:email, :username, :follow_id)
  end
end
