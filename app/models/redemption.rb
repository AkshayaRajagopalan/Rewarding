class Redemption < ApplicationRecord
  belongs_to :user
  belongs_to :reward

  after_create :deduct_user_points
  validate :sufficient_points?

  def deduct_user_points
    ActiveRecord::Base.transaction do
      user.update!(points_balance: user_points - reward_points)
    end
  end

  def sufficient_points?
    return if reward_points <= user_points

    errors.add(:base,
               "Need #{reward_points - user_points} more points to redeem")
  end

  def user_points
    user.points_balance
  end

  def reward_points
    reward.points_required
  end
end
