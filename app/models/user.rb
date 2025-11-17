class User < ApplicationRecord
  has_secure_password

  has_many :redemptions, dependent: :destroy

  validates :email, presence: true, uniqueness: true

  before_create :set_default_points_balance

  def set_default_points_balance
    self.points_balance = 1000
  end
end
