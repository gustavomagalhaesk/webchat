class MessagesController < ApplicationController
  def create
    @room = Room.find(params[:room_id])
    @message = @room.messages.new(message_params)
    @message.user = current_user

    respond_to do |format|
      if @message.save
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "new_message",
            partial: "messages/form",
            locals: { room: @room, message: Message.new }
          )
        end
        format.html { redirect_to @room }
      end
    end
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end
end