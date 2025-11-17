require "rails_helper"
# rubocop:disable Metrics/BlockLength
RSpec.describe SessionsController, type: "request" do
  before(:each) do
    @user = User.create!(email: "test@test.com", password: "test_password")
    @params = {
      email:    "test@test.com",
      password: "test_password"
    }
  end

  describe "create" do
    it "finds and assigns user to session" do
      post "/login", params: @params
      expect(response).to have_http_status(:ok)

      expect(session[:user_id]).to eq(@user.id)
    end

    it "returns user object on successful login" do
      post "/login", params: @params
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(@user.email)
      expect(response.body).to include(@user.points_balance.to_s)
    end

    it "returns error on failed login" do
      post "/login", params: { email: "test@test.com", password: "wrong_password" }
      expect(response).to have_http_status(:unauthorized)
      expect(response.body).to include("Invalid email or password")
    end
  end

  describe "destroy" do
    it "deletes the session" do
      post "/login", params: @params
      delete "/logout"
      expect(session[:user_id]).to be_nil
      expect(response).to have_http_status(:no_content)
    end
  end
end

# rubocop:enable Metrics/BlockLength
