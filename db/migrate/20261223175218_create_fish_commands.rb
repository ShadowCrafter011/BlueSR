class CreateFishCommands < ActiveRecord::Migration[8.1]
  def change
    create_table :fish_commands do |t|
      t.string :sent_by
      t.integer :amount
      t.references :custom_fish, null: false, foreign_key: true

      t.timestamps
    end
  end
end
