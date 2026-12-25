class CreateAmountTrolls < ActiveRecord::Migration[8.1]
  def change
    create_table :amount_trolls do |t|
      t.string :username
      t.integer :amount

      t.timestamps
    end
  end
end
