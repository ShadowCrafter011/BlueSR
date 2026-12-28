class RickrollTrollsController < TrollsController
  private
  def model_class
    RickrollTroll
  end

  def permitted_params
    params.require(:rickroll_troll).permit(:username)
  end
end
