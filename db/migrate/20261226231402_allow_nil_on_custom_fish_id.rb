class AllowNilOnCustomFishId < ActiveRecord::Migration[8.1]
  def change
    change_column_null :fish_commands, :custom_fish_id, true
  end
end
