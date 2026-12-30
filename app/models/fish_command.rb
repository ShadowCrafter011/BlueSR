class FishCommand < ApplicationRecord
  belongs_to :custom_fish, optional: true

  scope :by_fish_type, ->(type) {
    joins(:custom_fish).where(custom_fishes: { fish_type: type })
  }
end
