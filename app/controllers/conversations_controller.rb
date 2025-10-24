class ConversationsController < ApplicationController
  before_action :set_conversation, only: %i[show]

  def index
    @conversations = Conversation.for_user(current_user).includes(:listing, :initiator, :recipient).order(updated_at: :desc)
  end

  def show
    unless @conversation.includes_user?(current_user)
      redirect_to conversations_path, alert: "Tilgang nektes."
      return
    end

    @message = Message.new
    @messages = @conversation.messages.includes(:user).order(:created_at)
  end

  def create
    listing = Listing.find(params[:listing_id])
    other_user = params[:recipient_id].present? ? User.find(params[:recipient_id]) : listing.user

    if other_user == current_user
      redirect_to listing_path(listing), alert: "Du kan ikke starte en samtale med deg selv."
      return
    end

    conversation = find_or_initialize_conversation(listing:, other_user:)

    if conversation.persisted? || conversation.save
      redirect_to conversation_path(conversation), notice: "Samtalen er klar."
    else
      redirect_to listing_path(listing), alert: conversation.errors.full_messages.to_sentence
    end
  end

  private

  def set_conversation
    @conversation = Conversation.find(params[:id])
  end

  def find_or_initialize_conversation(listing:, other_user:)
    Conversation
      .where(listing:, initiator: current_user, recipient: other_user)
      .or(Conversation.where(listing:, initiator: other_user, recipient: current_user))
      .first_or_initialize do |conversation|
        conversation.initiator = current_user
        conversation.recipient = other_user
      end
  end
end
