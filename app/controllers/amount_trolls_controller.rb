class AmountTrollsController < ApplicationController
  before_action :require_login!

  def create
    amount_troll = AmountTroll.new amount_troll_params
    flash.alert = amount_troll.errors.full_messages.join("; ") unless amount_troll.save

    redirect_to root_path
  end

  def destroy
    AmountTroll.find(params[:id]).destroy
    redirect_to root_path
  end

  private
  def amount_troll_params
    params.require(:amount_troll).permit(:username, :amount)
  end
end
