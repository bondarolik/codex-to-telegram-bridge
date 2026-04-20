class AddDefaultsAndIndexesToTasks < ActiveRecord::Migration[8.1]
  def change
    change_column_default :tasks, :status, from: nil, to: "active"
    change_column_null :tasks, :status, false

    change_column_null :tasks, :title, false
    change_column_null :tasks, :slug, false
    change_column_null :tasks, :project_id, false
    change_column_null :tasks, :chat_session_id, false

    add_index :tasks, :slug
    add_index :tasks, :status
    add_index :tasks, :branch_name
    add_index :tasks, [:project_id, :slug], unique: true
    add_index :tasks, [:chat_session_id, :status]
  end
end
