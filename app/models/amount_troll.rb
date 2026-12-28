class AmountTroll < ApplicationRecord
  validates :username, presence: true, uniqueness: true
  validates :amount, presence: true

  def self.troll(username)
    amount_troll = AmountTroll.find_by(username:)
    return nil unless amount_troll

    FishCommand.create(username:, amount: amount_troll.amount, custom_fish: CustomFish.first)
    "#{amount_troll.amount} fish"
  end
end
