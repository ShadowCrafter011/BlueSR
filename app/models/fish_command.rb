class FishCommand < ApplicationRecord
  belongs_to :custom_fish, optional: true

  after_create_commit :broadcast_fishing_stats

  scope :by_fish_type, ->(type) {
    joins(:custom_fish).where(custom_fishes: { fish_type: type })
  }

  def self.top_fisher
    FishCommand.select("username, SUM(amount) AS total_amount")
      .group(:username)
      .order("total_amount DESC")
      .first
  end

  private
  def broadcast_fishing_stats
    broadcast_update_to(
      username,
      :fishing_stats,
      target: "fishing_stats",
      partial: "home/fishing_stats",
      locals: { user: username }
    )

    broadcast_update_to(
      :total_fish,
      target: "total_fish",
      partial: "home/total_fish"
    )

    broadcast_update_to(
      :top_fisher,
      target: "top_fisher",
      partial: "home/top_fisher",
      locals: { top_fisher: FishCommand.top_fisher }
    )
  end
end
