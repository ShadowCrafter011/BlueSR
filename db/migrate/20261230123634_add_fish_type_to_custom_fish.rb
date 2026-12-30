class AddFishTypeToCustomFish < ActiveRecord::Migration[8.1]
  def change
    add_column :custom_fishes, :fish_type, :integer, default: 2
  end
end
