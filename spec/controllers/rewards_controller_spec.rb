require "rails_helper"
RSpec.describe RewardsController, type: "request" do
  fixtures :users
  describe "show" do
    let(:session) { { user_id: users(:one).id } }

    before do
      allow_any_instance_of(ApplicationController).to receive(:session).and_return(session)
    end

    it "returns all rewards" do
      get "/rewards"
      expect(response).to have_http_status(:ok)

      reward_names = Reward.all.pluck(:name)
      reward_names.each do |name|
        expect(response.body).to include(name)
      end
    end
  end
end
