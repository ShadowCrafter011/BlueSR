class BrokenRod < ApplicationRecord
  validates :username, presence: true, uniqueness: true
end
