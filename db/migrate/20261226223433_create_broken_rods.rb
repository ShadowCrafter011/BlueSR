class CreateBrokenRods < ActiveRecord::Migration[8.1]
  def change
    create_table :broken_rods do |t|
      t.string :username

      t.timestamps
    end
  end
end
