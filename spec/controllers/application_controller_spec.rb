require "rails_helper"
# rubocop:disable Metrics/BlockLength
RSpec.describe ApplicationController, type: "request" do
  fixtures :users, :rewards
  describe "authorizes user for actions" do
    let(:user) { User.create!(email: "test@test.com", password: "password") }
    let(:session) { { user_id: user.id } }

    it "allows access to authorized users" do
      allow_any_instance_of(ApplicationController).to receive(:session).and_return(session)
      get "/me"
      expect(response).to have_http_status(:ok)
    end

    it "redirects to liogin for unauthorized users" do
      allow_any_instance_of(ApplicationController).to receive(:session).and_return({})
      get "/me"
      expect(response).to have_http_status(:found)
      expect(response).to redirect_to("/login")
    end

    it "redirects to login for unauthorized users on other actions" do
      allow_any_instance_of(ApplicationController).to receive(:session).and_return({})
      get "/rewards"
      expect(response).to have_http_status(:found)
      expect(response).to redirect_to("/login")
      get "/redemptions"
      expect(response).to have_http_status(:found)
      expect(response).to redirect_to("/login")
      post "/redeem", params: { reward_id: 1, user_id: 1 }
      expect(response).to have_http_status(:found)
      expect(response).to redirect_to("/login")
    end

    it "allows access to authorized users for other actions" do
      allow_any_instance_of(ApplicationController).to receive(:session).and_return(session)
      reward = rewards(:one)
      user = users(:one)
      get "/rewards"
      expect(response).to have_http_status(:ok)
      get "/redemptions"
      expect(response).to have_http_status(:ok)
      post "/redeem", params: { reward_id: reward.id, user_id: user.id }
      expect(response).to have_http_status(:created)
    end
  end
end

# rubocop:enable Metrics/BlockLength
