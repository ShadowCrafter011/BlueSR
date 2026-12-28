class TextTrollsController < ApplicationController
  before_action :require_login!

  def create
    text_troll = TextTroll.new text_troll_params
    flash.alert = text_troll.errors.full_messages.join("; ") unless text_troll.save

    redirect_to root_path
  end

  def destroy
    TextTroll.find(params[:id]).destroy
    redirect_to root_path
  end

  private
  def text_troll_params
    params.require(:text_troll).permit(:username, :answer)
  end
end
