module HomeHelper
  def total_fish(username)
    FishCommand.where(username:).sum :amount
  end

  def unique_fish(username)
    fish_type_count(username, :custom)
  end

  def legendary_fish(username)
    fish_type_count(username, :legendary)
  end

  def time_left(username)
    fish_cooldown = ENV.fetch("FISH_COOLDOWN", 600)
    fishes = FishCommand.order(created_at: :desc).where(username:)
    (fish_cooldown.seconds - (Time.now - fishes.first.created_at).seconds).ceil
  end

  private
  def fish_type_count(username, type)
    FishCommand.where(username:).by_fish_type(type).count
  end
end
