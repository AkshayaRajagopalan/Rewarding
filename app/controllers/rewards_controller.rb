class RewardsController < ApplicationController
  def show
    rewards = Reward.all
    render json: rewards
  end
end
