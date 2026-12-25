class AdminController < ApplicationController
  before_action :require_login!

  def index
  end

  def add_custom_fish
    CustomFish.create custom_fish_params
    redirect_to root_path
  end

  def remove_custom_fish
    fish = CustomFish.find(params[:custom_fish_id])

    if fish.fish_commands.count == 0 && !fish.is_default?
      fish.destroy
    end

    redirect_to root_path
  end

  def custom_fish_params
    params.require(:custom_fish).permit(:answer)
  end
end
