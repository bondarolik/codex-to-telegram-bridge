class AddDefaultsAndIndexesToMessages < ActiveRecord::Migration[8.1]
  def change
    change_column_null :messages, :role, false
    change_column_null :messages, :source, false
    change_column_null :messages, :body, false
    change_column_null :messages, :chat_session_id, false

    change_column_default :messages, :metadata, from: nil, to: {}

    add_index :messages, :role
    add_index :messages, :source
    add_index :messages, :telegram_message_id
    add_index :messages, [:chat_session_id, :created_at]
    add_index :messages, [:task_id, :created_at]
  end
end
