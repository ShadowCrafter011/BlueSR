class StreamElementsController < ApplicationController
  before_action :require_token!

  def fish
    return head :no_content if [ "$(sender)", "$(sender))", "$" ].include?(params[:username])

    return render :no_username unless params[:username].present?

    return render :fishing_disabled unless Setting.fishing_enabled

    @fish = troll(params[:username])
    return if @fish.present?

    if Random.rand < ENV.fetch("LEGENDARY_FISH_CHANCE", 1.0 / 10_000).to_f
      FishCommand.create(username: params[:username], amount: 1, custom_fish: CustomFish.legendary_fish)
      return render :legendary
    end

    if Random.rand > ENV.fetch("SPECIAL_FISH_CHANCE", 0.1).to_f
      fish_amount = Random.rand(100)
      @fish = "#{fish_amount} fish"
      FishCommand.create(username: params[:username], amount: fish_amount, custom_fish: CustomFish.default_fish)
    else
      random_offset = Random.rand(CustomFish.custom.count)
      custom_fish = CustomFish.custom.order(id: :asc).offset(random_offset).limit(1).first
      FishCommand.create(username: params[:username], amount: 1, custom_fish:)
      @fish = custom_fish.answer
    end
  end

  private
  def troll(username)
    AmountTroll.troll(username) ||
    TextTroll.troll(username) ||
    RickrollTroll.troll(username)
  end

  def require_token!
    render :unauthorized unless params[:token] == Rails.application.credentials.dig(:api, :token)
  end
end
