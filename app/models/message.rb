class Message < ApplicationRecord
  include ActionView::RecordIdentifier

  belongs_to :conversation, touch: true
  belongs_to :user

  validates :body, presence: true, length: { maximum: 1_000 }

  delegate :listing, to: :conversation

  after_create_commit -> { broadcast_new_message }

  private

  def broadcast_new_message
    broadcast_append_later_to conversation,
                              target: dom_id(conversation, :messages),
                              partial: "messages/message",
                              locals: { message: self }
  end
end
