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

  def last_fished(username)
    fishes = FishCommand.order(created_at: :desc).where(username:)
    fishes.first.created_at.to_i
  end

  private
  def fish_type_count(username, type)
    FishCommand.where(username:).by_fish_type(type).count
  end
end
