class StreamElementsController < ApplicationController
  def fish
    return head :no_content if [ "$(sender)", "$(sender))", "$" ].include?(params[:username])

    return render text: "No username provided" unless params[:username].present?

    @fish = troll(params[:username])
    return if @fish.present?

    if Random.rand >= ENV.fetch("SPECIAL_FISH_CHANCE", 0.1).to_f
      fish_amount = Random.rand(100)
      @fish = "#{fish_amount} fish"
      FishCommand.create(username: params[:username], amount: fish_amount, custom_fish: CustomFish.first)
    else
      random_offset = Random.rand(CustomFish.count - 1) + 1
      custom_fish = CustomFish.order(id: :asc).offset(random_offset).first
      FishCommand.create(username: params[:username], amount: 1, custom_fish:)
      @fish = custom_fish.answer
    end
  end

  def total
  end

  def top
    @top_fisher = FishCommand.select("username, SUM(amount) AS total_amount")
      .group(:username)
      .order("total_amount DESC")
      .first
  end

  private
  def troll(username)
    AmountTroll.troll(username)
  end
end
