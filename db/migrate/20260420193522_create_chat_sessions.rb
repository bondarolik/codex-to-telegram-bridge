class CreateChatSessions < ActiveRecord::Migration[8.1]
  def change
    create_table :chat_sessions do |t|
      t.integer :telegram_chat_id, limit: 8
      t.integer :telegram_user_id, limit: 8
      t.string :status
      t.text :context_summary
      t.datetime :last_message_at
      t.references :project, null: false, foreign_key: true
      t.references :current_task, null: true, foreign_key: { to_table: :tasks }

      t.timestamps
    end
  end
end
