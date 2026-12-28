class Rickroll < ApplicationRecord
  def self.find_word(offset)
    Rickroll.offset(offset % Rickroll.count).first.word
  end
end
