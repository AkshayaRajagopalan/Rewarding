require "rails_helper"
# rubocop:disable Metrics/BlockLength
RSpec.describe RedemptionsController, type: "request" do
  fixtures :users, :rewards
  describe "create" do
    let(:user) { users(:one) }
    let(:reward) { rewards(:one) }
    let(:params) do
      {
        user_id:   user.id,
        reward_id: reward.id
      }
    end

    let(:session) { { user_id: user.id } }

    before do
      allow_any_instance_of(ApplicationController).to receive(:session).and_return(session)
    end

    it "creates a new redemption with the correct params" do
      expect { post "/redeem", params: params }.to change(Redemption, :count).by(1)
      expect(response).to have_http_status(:created)

      redemption = Redemption.last
      expect(redemption.user).to eq(user)
      expect(redemption.reward).to eq(reward)
    end

    it "returns a redemption object with created status" do
      post "/redeem", params: params
      redemption = Redemption.last
      expect(response.body).to include(redemption.user.id.to_s)
      expect(response.body).to include(redemption.reward.id.to_s)
      expect(response).to have_http_status(:created)
    end
  end
end

# rubocop:enable Metrics/BlockLength
