class AmountTrollsController < TrollsController
  private
  def model_class
    AmountTroll
  end

  def permitted_params
    params.require(:amount_troll).permit(:username, :amount)
  end
end
