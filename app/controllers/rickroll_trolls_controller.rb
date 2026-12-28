class RickrollTrollsController < ApplicationController
  before_action :require_login!

  def create
    rickroll_troll = RickrollTroll.new rickroll_troll_params
    flash.alert = rickroll_troll.errors.full_messages.join("; ") unless rickroll_troll.save

    redirect_to root_path
  end

  def destroy
    RickrollTroll.find(params[:id]).destroy
    redirect_to root_path
  end

  private
  def rickroll_troll_params
    params.require(:rickroll_troll).permit(:username)
  end
end
