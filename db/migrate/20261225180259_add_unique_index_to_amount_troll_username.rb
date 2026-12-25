class AddUniqueIndexToAmountTrollUsername < ActiveRecord::Migration[8.1]
  def change
    add_index :amount_trolls, :username, unique: true
  end
end
