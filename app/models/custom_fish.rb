class CustomFish < ApplicationRecord
  has_many :fish_commands
  validates :answer, presence: true

  def is_default?
    id == 0
  end
end
