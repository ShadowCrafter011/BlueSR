class RickrollTroll < ApplicationRecord
  validates :username, presence: true, uniqueness: true
  validates :offset, presence: true

  before_action :require_login!

  def self.troll(username)
    troll = RickrollTroll.find_by(username:)
    return unless troll.present?
    word = troll.next_word
    troll.increase_offset

    FishCommand.create username:, amount: 1

    word
  end

  def next_word
    Rickroll.find_word(offset)
  end

  def increase_offset
    self.offset += 1
    self.save
  end
end
