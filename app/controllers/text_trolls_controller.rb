class TextTrollsController < TrollsController
  private
  def model_class
    TextTroll
  end

  def permitted_params
    params.require(:text_troll).permit(:username, :answer)
  end
end
