class RedemptionsController < ApplicationController
  # skip_before_action :verify_authenticity_token

  def create
    redemption = ActiveRecord::Base.transaction do
      Redemption.create!(redemption_params)
    end

    render json: redemption, status: :created
  end

  def redemption_params
    params.permit(:reward_id, :user_id)
  end
end
