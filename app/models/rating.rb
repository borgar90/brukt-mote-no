class Rating < ApplicationRecord
  belongs_to :deal
  belongs_to :rater, class_name: "User"
  belongs_to :ratee, class_name: "User"

  scope :pending, -> { where(score: nil) }
  scope :submitted, -> { where.not(score: nil) }

  validates :rater_id, uniqueness: { scope: :deal_id }
  validates :score, inclusion: { in: 1..5 }, allow_nil: true
  validate :different_rater_and_ratee

  def submit!(score:, comment: nil)
    update!(score:, comment:, submitted_at: Time.current)
  end

  private

  def different_rater_and_ratee
    return unless rater_id == ratee_id

    errors.add(:ratee_id, "cannot be the same as the rater")
  end
end
