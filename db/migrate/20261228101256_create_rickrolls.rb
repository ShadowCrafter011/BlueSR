class CreateRickrolls < ActiveRecord::Migration[8.1]
  def change
    create_table :rickrolls do |t|
      t.string :word

      t.timestamps
    end
  end
end
