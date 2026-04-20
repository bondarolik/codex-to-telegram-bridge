class CreateMessages < ActiveRecord::Migration[8.1]
  def change
    create_table :messages do |t|
      t.string :role
      t.string :source
      t.text :body
      t.integer :telegram_message_id, limit: 8
      t.json :metadata
      t.references :chat_session, null: false, foreign_key: true
      t.references :task, null: false, foreign_key: true

      t.timestamps
    end
  end
end
