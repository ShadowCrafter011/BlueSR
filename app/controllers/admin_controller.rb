class AdminController < ApplicationController
  before_action :require_login!

  def index
  end

  def add_custom_fish
    fish = CustomFish.new custom_fish_params
    flash.alert = fish.errors.full_messages.join("; ") unless fish.save
    redirect_to admin_root_path
  end

  def remove_custom_fish
    fish = CustomFish.find(params[:custom_fish_id])

    if fish.can_remove?
      fish.destroy
    end

    redirect_to admin_root_path
  end

  def toggle_fishing
    Setting.fishing_enabled = !Setting.fishing_enabled
    redirect_to admin_root_path
  end

  def custom_fish_params
    params.require(:custom_fish).permit(:answer)
  end
end
