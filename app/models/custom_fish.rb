class CustomFish < ApplicationRecord
  has_many :fish_commands
  validates :answer, presence: true

  enum :fish_type, [ :custom, :default, :legendary ]

  scope :ordered_fish, -> {
    order(:fish_type, created_at: :desc)
  }

  def can_remove?
    fish_commands.count == 0 && !default? && !legendary?
  end

  def self.default_fish
    find_by(fish_type: :default)
  end

  def self.legendary_fish
    find_by(fish_type: :legendary)
  end
end
