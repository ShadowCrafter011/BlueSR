class TextTroll < ApplicationRecord
  validates :username, presence: true, uniqueness: true
  validates :answer, presence: true

  def self.troll(username)
    text_troll = TextTroll.find_by(username:)
    return nil unless text_troll

    FishCommand.create(username:, amount: 1)
    text_troll.answer
  end
end
