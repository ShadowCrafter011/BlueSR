class StreamElementsController < ApplicationController
  def fish
    return head :no_content if [ "$(sender)", "$(sender))", "$" ].include?(params[:username])

    return render :no_username unless params[:username].present?

    return render :fishing_disabled unless Setting.fishing_enabled

    @fish = troll(params[:username])
    return if @fish.present?

    return render "broken_rod" if BrokenRod.exists? username: params[:username]

    if Random.rand <= ENV.fetch("ROD_BREAKING_CHANCE", 0.01).to_f
      BrokenRod.create username: params[:username]
      return render "rod_broke"
    end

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

  def repair
    @repaired = BrokenRod.exists? username: params[:username]
    BrokenRod.find_by(username: params[:username])&.destroy
  end

  def my_fish
    normal_fish = FishCommand.where(username: params[:username], custom_fish: CustomFish.first)
    @unique_fish = FishCommand.where(username: params[:username]).count - normal_fish.count
    @normal_fish = normal_fish.sum(:amount)
  end

  private
  def troll(username)
    AmountTroll.troll(username) ||
    TextTroll.troll(username) ||
    RickrollTroll.troll(username)
  end
end
