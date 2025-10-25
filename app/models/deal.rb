class Deal < ApplicationRecord
  belongs_to :listing
  belongs_to :seller, class_name: "User"
  belongs_to :buyer, class_name: "User"

  has_many :ratings, dependent: :destroy

  enum :status, { pending: 0, completed: 1, cancelled: 2 }

  validates :listing_id, uniqueness: true
  validates :buyer_id, uniqueness: { scope: :listing_id }
  validates :buyer_id, comparison: { other_than: :seller_id }

  after_commit :ensure_rating_prompts, if: :completed?

  delegate :title, to: :listing

  def participants
    [seller, buyer]
  end

  private

  def ensure_rating_prompts
    ratings.find_or_create_by!(rater: seller, ratee: buyer)
    ratings.find_or_create_by!(rater: buyer, ratee: seller)
  end
end
