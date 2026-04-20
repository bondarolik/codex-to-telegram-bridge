class AddDefaultsAndIndexesToCodexRuns < ActiveRecord::Migration[8.1]
  def change
    change_column_default :codex_runs, :status, from: nil, to: "queued"
    change_column_null :codex_runs, :status, false

    change_column_default :codex_runs, :files_changed_count, from: nil, to: 0
    change_column_null :codex_runs, :files_changed_count, false

    change_column_default :codex_runs, :metadata, from: nil, to: {}

    change_column_null :codex_runs, :chat_session_id, false
    change_column_null :codex_runs, :project_id, false
    change_column_null :codex_runs, :message_id, false

    add_index :codex_runs, :status
    add_index :codex_runs, :codex_session_id
    add_index :codex_runs, :started_at
    add_index :codex_runs, :finished_at
    add_index :codex_runs, [:chat_session_id, :created_at]
    add_index :codex_runs, [:task_id, :created_at]
    add_index :codex_runs, [:project_id, :status]
  end
end
