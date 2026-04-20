class CreateCodexRuns < ActiveRecord::Migration[8.1]
  def change
    create_table :codex_runs do |t|
      t.string :status
      t.text :prompt_body
      t.text :final_report
      t.text :raw_output
      t.text :error_output
      t.string :codex_session_id
      t.string :working_directory
      t.string :branch_name
      t.integer :files_changed_count
      t.json :metadata
      t.datetime :started_at
      t.datetime :finished_at
      t.references :chat_session, null: false, foreign_key: true
      t.references :task, null: false, foreign_key: true
      t.references :project, null: false, foreign_key: true
      t.references :message, null: false, foreign_key: true

      t.timestamps
    end
  end
end
