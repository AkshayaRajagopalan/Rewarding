require "rails_helper"
# rubocop:disable Metrics/BlockLength
RSpec.describe User, type: :model do
  fixtures :users, :redemptions

  before(:each) do
    @user = users(:one)
    @redemption1 = redemptions(:one)
    @redemption2 = redemptions(:two)
    @redemption3 = redemptions(:three)
  end

  describe "associations on user model" do
    it "has many redemptions" do
      assert_equal @user.redemptions.count, 2
      assert_includes @user.redemptions, @redemption1
      assert_includes @user.redemptions, @redemption2
      expect(@user.redemptions).not_to include @redemption3
    end
  end

  describe "validations" do
    context "validates email" do
      it "validates presence of email" do
        user = User.new(email: nil)
        expect(user.valid?).to be false
        expect(user.errors[:email]).to include("can't be blank")
      end

      it "validates uniqueness of email" do
        user = User.new(email: @user.email)
        expect(user.valid?).to be false
        expect(user.errors[:email]).to include("has already been taken")
      end
    end

    context "validates password" do
      it "validates presence of password" do
        user = User.new(password: nil)
        expect(user.valid?).to be false
        expect(user.errors[:password]).to include("can't be blank")
      end
    end
  end

  describe "callbacks" do
    it "sets default points balance to 1000" do
      user = User.create(email: "test@example.com", password: "password")
      expect(user.points_balance).to eq(1000)
    end
  end
end

# rubocop:enable Metrics/BlockLength
