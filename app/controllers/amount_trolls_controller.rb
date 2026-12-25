class AmountTrollsController < ApplicationController
  before_action :require_login!

  def create
    AmountTroll.create amount_troll_params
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
