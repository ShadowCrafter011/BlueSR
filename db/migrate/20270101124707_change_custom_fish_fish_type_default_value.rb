class ChangeCustomFishFishTypeDefaultValue < ActiveRecord::Migration[8.1]
  def change
    change_column_default :custom_fishes, :fish_type, from: 0, to: 2
  end
end
