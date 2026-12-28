class CreateRickrollTrolls < ActiveRecord::Migration[8.1]
  def change
    create_table :rickroll_trolls do |t|
      t.string :username
      t.integer :offset, default: 0

      t.timestamps
    end
  end
end
