class AddDefaultsAndIndexesToChatSessions < ActiveRecord::Migration[8.1]
  def change
    change_column_default :chat_sessions, :status, from: nil, to: "active"
    change_column_null :chat_sessions, :status, false

    change_column_null :chat_sessions, :telegram_chat_id, false
    change_column_null :chat_sessions, :telegram_user_id, false

    add_index :chat_sessions, :telegram_chat_id
    add_index :chat_sessions, :telegram_user_id
    add_index :chat_sessions, :status
    add_index :chat_sessions, :last_message_at
    add_index :chat_sessions, [:telegram_chat_id, :telegram_user_id]
  end
end
