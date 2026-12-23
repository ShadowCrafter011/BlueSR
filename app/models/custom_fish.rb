class CustomFish < ApplicationRecord
  has_many :fish_commands
  validates :answer, presence: true
end
