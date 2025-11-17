class UsersController < ApplicationController
  skip_before_action :authorize, only: :create

  def create
    user = ActiveRecord::Base.transaction do
      User.create!(user_params)
    end
    session[:user_id] = user.id
    render json: user, status: :created
  end

  def show
    render json: @current_user
  end

  def redemptions
    redemptions = @current_user.redemptions
    rewards = redemptions&.map(&:reward)
    render json: rewards
  end

  private

  def user_params
    params.permit(:email, :password, :password_confirmation)
  end
end
