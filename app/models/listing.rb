class Listing < ApplicationRecord
  belongs_to :user
  has_many :conversations, dependent: :destroy
  has_many :messages, through: :conversations
  has_one :deal, dependent: :destroy

  enum :listing_type, { sale: 0, trade: 1, giveaway: 2 }
  enum :status, { available: 0, reserved: 1, completed: 2 }

  validates :title, :description, :category, :condition, :location, :listing_type, :status, presence: true

  scope :recent, -> { order(created_at: :desc) }
  scope :open, -> { where(status: [:available, :reserved]) }

  def owner?(candidate)
    user == candidate
  end
end
