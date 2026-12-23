class RemoveWeightFromCustomFish < ActiveRecord::Migration[8.1]
  def change
    remove_column :custom_fishes, :weight, :integer
  end
end
