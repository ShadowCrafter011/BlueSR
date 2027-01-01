class RemoveBrokenRod < ActiveRecord::Migration[8.1]
  def change
    drop_table :broken_rods
  end
end
