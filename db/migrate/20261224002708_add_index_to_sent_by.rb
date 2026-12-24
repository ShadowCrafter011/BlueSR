class AddIndexToSentBy < ActiveRecord::Migration[8.1]
  def change
    add_index :fish_commands, :sent_by
  end
end
