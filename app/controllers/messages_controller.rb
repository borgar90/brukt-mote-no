class MessagesController < ApplicationController
  def create
    @conversation = Conversation.find(params[:conversation_id])

    unless @conversation.includes_user?(current_user)
      redirect_to conversations_path, alert: "Du er ikke del av denne samtalen."
      return
    end

    @message = @conversation.messages.build(message_params.merge(user: current_user))

    if @message.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to conversation_path(@conversation) }
      end
    else
      @messages = @conversation.messages.includes(:user).order(:created_at)
      render "conversations/show", status: :unprocessable_entity
    end
  end

  private

  def message_params
    params.require(:message).permit(:body)
  end
end
