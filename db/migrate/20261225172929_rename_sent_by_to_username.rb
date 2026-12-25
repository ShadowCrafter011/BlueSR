class RenameSentByToUsername < ActiveRecord::Migration[8.1]
  def change
    rename_column :fish_commands, :sent_by, :username
  end
end
