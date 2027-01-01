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

  def custom_fish_counts(username)
    custom_fish = CustomFish.order(:id).custom

    fish_counts = FishCommand
      .where(username:, custom_fish:)
      .group(:custom_fish_id)
      .count

    custom_fish.map do |fish|
      [ fish.answer, fish_counts.fetch(fish.id, 0) ]
    end
  end

  private
  def fish_type_count(username, type)
    FishCommand.where(username:).by_fish_type(type).count
  end
end
