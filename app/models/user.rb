class User < ApplicationRecord
  has_secure_password

  has_many :listings, dependent: :destroy
  has_many :conversations_as_initiator, class_name: "Conversation", foreign_key: :initiator_id, dependent: :destroy, inverse_of: :initiator
  has_many :conversations_as_recipient, class_name: "Conversation", foreign_key: :recipient_id, dependent: :destroy, inverse_of: :recipient
  has_many :messages, dependent: :destroy
  has_many :deals_as_seller, class_name: "Deal", foreign_key: :seller_id, dependent: :nullify, inverse_of: :seller
  has_many :deals_as_buyer, class_name: "Deal", foreign_key: :buyer_id, dependent: :nullify, inverse_of: :buyer
  has_many :ratings_given, class_name: "Rating", foreign_key: :rater_id, dependent: :destroy, inverse_of: :rater
  has_many :ratings_received, class_name: "Rating", foreign_key: :ratee_id, dependent: :destroy, inverse_of: :ratee

  validates :username, presence: true, uniqueness: true
  validates :email, presence: true, uniqueness: true
  validates :password, length: { minimum: 8 }, allow_nil: true

  def conversations
    Conversation.for_user(self)
  end

  def average_rating
    ratings_received.average(:score)&.round(1)
  end

  def display_name
    username.presence || email
  end
end
