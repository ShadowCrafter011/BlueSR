class HomeController < ApplicationController
  def index
    @top_fisher = FishCommand.top_fisher
  end

  def user
    fishes = FishCommand.order(created_at: :desc).where(username: params[:username])

    unless fishes.count > 0
      flash.alert = "Username not found either you misspelled it or haven't fished yet"
      redirect_to root_path
    end
  end
end
