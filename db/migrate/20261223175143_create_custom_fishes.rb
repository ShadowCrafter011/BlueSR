class CreateCustomFishes < ActiveRecord::Migration[8.1]
  def change
    create_table :custom_fishes do |t|
      t.string :answer
      t.integer :weight

      t.timestamps
    end
  end
end
