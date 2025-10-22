class Api::V1::PostsController < ApplicationController
  before_action :check_if_post_exists, except: [ :index ]
  def index
    @posts = posts
  end

  def show
    unless post
      render json: { error: [ "Post not found" ] }, status: :not_found
    end
  end

  def create
    @post = posts.create(post_params)

    if @post.persisted?
      render :show
    else
      render_errors(post)
    end
  end

  def update
    if post.update(post_params)
      render :show
    else
      render_errors(post)
    end
  end

  def destroy
    unless post.destroy
      render_errors(post)
    end
  end

  private

  def post
    @post ||= posts.find_by(id: params[:id])
  end

  def posts
    @posts ||= current_user.posts
  end

  def check_if_post_exists
    unless post
      render json: { errors: [ "Post not found" ] }, status: :not_found
    end
  end

  def post_params
    params.require(:post).permit(:content, :visibility)
  end
end
