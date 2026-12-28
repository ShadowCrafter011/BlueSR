class AddIndexToUsernameInTrolls < ActiveRecord::Migration[8.1]
  def change
    add_index :broken_rods, :username, unique: true
    add_index :text_trolls, :username, unique: true
    add_index :rickroll_trolls, :username, unique: true
  end
end
