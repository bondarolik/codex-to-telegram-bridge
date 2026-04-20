class CreateTasks < ActiveRecord::Migration[8.1]
  def change
    create_table :tasks do |t|
      t.string :title
      t.string :slug
      t.string :status
      t.text :goal
      t.text :working_summary
      t.text :acceptance_notes
      t.string :branch_name
      t.references :project, null: false, foreign_key: true
      t.references :chat_session, null: false, foreign_key: true

      t.timestamps
    end
  end
end
