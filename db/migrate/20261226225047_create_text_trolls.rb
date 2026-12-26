class CreateTextTrolls < ActiveRecord::Migration[8.1]
  def change
    create_table :text_trolls do |t|
      t.string :username
      t.string :answer

      t.timestamps
    end
  end
end
