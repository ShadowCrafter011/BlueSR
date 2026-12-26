class FishCommand < ApplicationRecord
  belongs_to :custom_fish, optional: true
end
