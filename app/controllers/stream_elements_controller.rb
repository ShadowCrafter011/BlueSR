class StreamElementsController < ApplicationController
  before_action :require_token!

  def fish
    return head :no_content if [ "$(sender)", "$(sender))", "$" ].include?(params[:username])

    return render :no_username unless params[:username].present?

    return render :fishing_disabled unless Setting.fishing_enabled

    @fish = troll(params[:username])
    return if @fish.present?

    # return render "broken_rod" if BrokenRod.exists? username: params[:username]

    # if Random.rand < ENV.fetch("ROD_BREAKING_CHANCE", 0.01).to_f
    #   BrokenRod.create username: params[:username]
    #   return render "rod_broke"
    # end

    if Random.rand < ENV.fetch("LEGENDARY_FISH_CHANCE", 1.0 / 10_000).to_f
      FishCommand.create(username: params[:username], amount: 1, custom_fish: CustomFish.legendary_fish)
      return render "legendary"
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
    user_fish = FishCommand.where(username: params[:username])

    @normal_fish = user_fish.by_fish_type(:default).sum(:amount)
    @unique_fish = user_fish.by_fish_type(:custom).count
    @legendary_fish = user_fish.by_fish_type(:legendary).count
  end

  def fish_time
    fish_cooldown = ENV.fetch("FISH_COOLDOWN", 600).to_i
    last_fish = FishCommand.order(created_at: :desc).where(username: params[:username]).first
    @can_fish = Time.now - last_fish.created_at > fish_cooldown.seconds
    @cooldown = fish_cooldown.seconds - Time.now + last_fish.created_at
  end

  private
  def troll(username)
    AmountTroll.troll(username) ||
    TextTroll.troll(username) ||
    RickrollTroll.troll(username)
  end

  def require_token!
    render "unauthorized" unless params[:token] == Rails.application.credentials.dig(:api, :token)
  end
end
