class AddExpiresAtToTasks < ActiveRecord::Migration[8.0]
  def change
    add_column :tasks, :expires_at, :datetime
  end
end
