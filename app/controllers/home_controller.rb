class HomeController < ApplicationController
  def index
    @top_fisher_refresh = ENV.fetch("TOP_FISHER_REFRESH_TIMEOUT", 300)
  end

  def top_fisher
    @top_fisher = FishCommand.select("username, SUM(amount) AS total_amount")
      .group(:username)
      .order("total_amount DESC")
      .first
    render layout: false
  end

  def user
    fishes = FishCommand.order(created_at: :desc).where(username: params[:username])

    unless fishes.count > 0
      flash.alert = "Username not found either you misspelled it or haven't fished yet"
      redirect_to root_path
    end
  end
end
