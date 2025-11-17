require "rails_helper"
# rubocop:disable Metrics/BlockLength
RSpec.describe UsersController, type: "request" do
  fixtures :users

  let(:params) do
    {
      email:                 "new_user@test.com",
      password:              "password",
      password_confirmation: "password"
    }
  end

  describe "create" do
    it "creates a new user with the correct params" do
      expect { post "/signup", params: }.to change(User, :count).by(1)
      expect(response).to have_http_status(:created)

      user = User.last
      expect(user.email).to eq("new_user@test.com")
    end

    it "sets points_balance to 1000 on creation" do
      post "/signup", params: params
      user = User.last
      expect(user.points_balance).to eq(1000)
    end

    it "returns a user object with created status" do
      post "/signup", params: params
      user = User.last
      expect(response.body).to include(user.email)
      expect(response.body).to include(user.points_balance.to_s)
      expect(response).to have_http_status(:created)
    end
  end

  describe "show" do
    let(:user) { users(:one) }
    let(:session) { { user_id: user.id } }

    before do
      allow_any_instance_of(ApplicationController).to receive(:session).and_return(session)
      get "/me"
    end

    it "returns the current user" do
      expect(response.body).to include(user.email)
      expect(response.body).to include(user.points_balance.to_s)
      expect(response).to have_http_status(:ok)
    end

    it "returns empty if no user is logged in" do
      allow_any_instance_of(ApplicationController).to receive(:session).and_return({})
      get "/me"

      assert_equal response.body, ""
    end
  end

  describe "redemptions" do
    let(:user) { users(:one) }
    let(:session) { { user_id: user.id } }

    before do
      allow_any_instance_of(ApplicationController).to receive(:session).and_return(session)
      get "/redemptions"
    end

    it "returns the user's redemptions" do
      expect(response.body).to include(user.redemptions.first.reward.name)
      expect(response.body).to include(user.redemptions.second.reward.name)
      expect(response).to have_http_status(:ok)
    end

    it "returns an empty array if no redemptions exist" do
      user.redemptions.destroy_all
      get "/redemptions"
      expect(response.body).to eq("[]")
    end
  end
end
# rubocop:enable Metrics/BlockLength
