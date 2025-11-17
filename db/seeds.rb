# Reward seeds
Rails.logger.debug "Seeding rewards..."

Rails.logger.debug "deleting all existing rewards and redemptions (since they belong to it)..."
Redemption.delete_all
Reward.delete_all
Rails.logger.debug "creating 10 rewards..."

# Create 10 rewards with incremental points required

(1..10).each do |i|
  ActiveRecord::Base.transaction do
    Reward.create!(
      name:            "Reward #{i}",
      description:     "$#{i * 10} gift card",
      points_required: i * 10,
      image_url:       "https://picsum.photos/#{200 + i}/#{300 + i}"
    )
  end
end

Rails.logger.debug "10 Rewards created with incremental points required from 10 to 100"
