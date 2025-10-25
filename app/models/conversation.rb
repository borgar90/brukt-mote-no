class Conversation < ApplicationRecord
  belongs_to :listing
  belongs_to :initiator, class_name: "User"
  belongs_to :recipient, class_name: "User"

  has_many :messages, dependent: :destroy

  enum :status, { active: 0, closed: 1 }

  validates :listing_id, uniqueness: { scope: [:initiator_id, :recipient_id] }

  scope :for_user, ->(user) { where(initiator: user).or(where(recipient: user)) }

  def participants
    [initiator, recipient]
  end

  def includes_user?(user)
    participants.include?(user)
  end
end
