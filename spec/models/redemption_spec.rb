require "rails_helper"
# rubocop:disable Metrics/BlockLength
RSpec.describe Redemption, type: :model do
  fixtures :users, :rewards

  before(:each) do
    @user = users(:one)
    @reward = rewards(:one)
    @user_low_points = users(:low_points)
  end

  describe "associations" do
    it "belongs to user" do
      redemption = Redemption.new(user: @user, reward: @reward)
      assert_equal @user, redemption.user
    end

    it "belongs to reward" do
      redemption = Redemption.new(user: @user, reward: @reward)
      assert_equal @reward, redemption.reward
    end
  end

  describe "validations" do
    it "validates and throws error if user doesnt have enough points" do
      redemption = Redemption.new(user: @user_low_points, reward: @reward)
      required_points = @reward.points_required - @user_low_points.points_balance

      expect(redemption.valid?).to be false
      assert_includes redemption.errors.full_messages,
                      "Need #{required_points} more points to redeem"
    end

    it "deducts user points after redemption" do
      redemption = Redemption.create!(user: @user, reward: @reward)
      @user.reload
      assert_equal 50, @user.points_balance
      assert_equal 50, redemption.user_points
      assert_equal 50, redemption.reward_points
    end
  end
end

# rubocop:enable Metrics/BlockLength
