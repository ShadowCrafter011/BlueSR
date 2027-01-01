class FishCommand < ApplicationRecord
  belongs_to :custom_fish, optional: true

  after_create_commit :broadcast_fishing_stats

  scope :by_fish_type, ->(type) {
    joins(:custom_fish).where(custom_fishes: { fish_type: type })
  }

  private
  def broadcast_fishing_stats
    broadcast_update_to(
      username,
      :fishing_stats,
      target: "fishing_stats",
      partial: "home/fishing_stats",
      locals: { user: username }
    )
  end
end
