# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_04_20_195321) do
  create_table "chat_sessions", force: :cascade do |t|
    t.text "context_summary"
    t.datetime "created_at", null: false
    t.integer "current_task_id"
    t.datetime "last_message_at"
    t.integer "project_id", null: false
    t.string "status", default: "active", null: false
    t.integer "telegram_chat_id", limit: 8, null: false
    t.integer "telegram_user_id", limit: 8, null: false
    t.datetime "updated_at", null: false
    t.index ["current_task_id"], name: "index_chat_sessions_on_current_task_id"
    t.index ["last_message_at"], name: "index_chat_sessions_on_last_message_at"
    t.index ["project_id"], name: "index_chat_sessions_on_project_id"
    t.index ["status"], name: "index_chat_sessions_on_status"
    t.index ["telegram_chat_id", "telegram_user_id"], name: "index_chat_sessions_on_telegram_chat_id_and_telegram_user_id"
    t.index ["telegram_chat_id"], name: "index_chat_sessions_on_telegram_chat_id"
    t.index ["telegram_user_id"], name: "index_chat_sessions_on_telegram_user_id"
  end

  create_table "codex_runs", force: :cascade do |t|
    t.string "branch_name"
    t.integer "chat_session_id", null: false
    t.string "codex_session_id"
    t.datetime "created_at", null: false
    t.text "error_output"
    t.integer "files_changed_count", default: 0, null: false
    t.text "final_report"
    t.datetime "finished_at"
    t.integer "message_id", null: false
    t.json "metadata", default: {}
    t.integer "project_id", null: false
    t.text "prompt_body"
    t.text "raw_output"
    t.datetime "started_at"
    t.string "status", default: "queued", null: false
    t.integer "task_id", null: false
    t.datetime "updated_at", null: false
    t.string "working_directory"
    t.index ["chat_session_id", "created_at"], name: "index_codex_runs_on_chat_session_id_and_created_at"
    t.index ["chat_session_id"], name: "index_codex_runs_on_chat_session_id"
    t.index ["codex_session_id"], name: "index_codex_runs_on_codex_session_id"
    t.index ["finished_at"], name: "index_codex_runs_on_finished_at"
    t.index ["message_id"], name: "index_codex_runs_on_message_id"
    t.index ["project_id", "status"], name: "index_codex_runs_on_project_id_and_status"
    t.index ["project_id"], name: "index_codex_runs_on_project_id"
    t.index ["started_at"], name: "index_codex_runs_on_started_at"
    t.index ["status"], name: "index_codex_runs_on_status"
    t.index ["task_id", "created_at"], name: "index_codex_runs_on_task_id_and_created_at"
    t.index ["task_id"], name: "index_codex_runs_on_task_id"
  end

  create_table "messages", force: :cascade do |t|
    t.text "body", null: false
    t.integer "chat_session_id", null: false
    t.datetime "created_at", null: false
    t.json "metadata", default: {}
    t.string "role", null: false
    t.string "source", null: false
    t.integer "task_id", null: false
    t.integer "telegram_message_id", limit: 8
    t.datetime "updated_at", null: false
    t.index ["chat_session_id", "created_at"], name: "index_messages_on_chat_session_id_and_created_at"
    t.index ["chat_session_id"], name: "index_messages_on_chat_session_id"
    t.index ["role"], name: "index_messages_on_role"
    t.index ["source"], name: "index_messages_on_source"
    t.index ["task_id", "created_at"], name: "index_messages_on_task_id_and_created_at"
    t.index ["task_id"], name: "index_messages_on_task_id"
    t.index ["telegram_message_id"], name: "index_messages_on_telegram_message_id"
  end

  create_table "projects", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "codex_mode"
    t.datetime "created_at", null: false
    t.string "default_branch"
    t.string "local_path", null: false
    t.string "name", null: false
    t.string "slug", null: false
    t.datetime "updated_at", null: false
    t.index ["active"], name: "index_projects_on_active"
    t.index ["slug"], name: "index_projects_on_slug", unique: true
  end

  create_table "tasks", force: :cascade do |t|
    t.text "acceptance_notes"
    t.string "branch_name"
    t.integer "chat_session_id", null: false
    t.datetime "created_at", null: false
    t.text "goal"
    t.integer "project_id", null: false
    t.string "slug", null: false
    t.string "status", default: "active", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.text "working_summary"
    t.index ["branch_name"], name: "index_tasks_on_branch_name"
    t.index ["chat_session_id", "status"], name: "index_tasks_on_chat_session_id_and_status"
    t.index ["chat_session_id"], name: "index_tasks_on_chat_session_id"
    t.index ["project_id", "slug"], name: "index_tasks_on_project_id_and_slug", unique: true
    t.index ["project_id"], name: "index_tasks_on_project_id"
    t.index ["slug"], name: "index_tasks_on_slug"
    t.index ["status"], name: "index_tasks_on_status"
  end

  add_foreign_key "chat_sessions", "projects"
  add_foreign_key "chat_sessions", "tasks", column: "current_task_id"
  add_foreign_key "codex_runs", "chat_sessions"
  add_foreign_key "codex_runs", "messages"
  add_foreign_key "codex_runs", "projects"
  add_foreign_key "codex_runs", "tasks"
  add_foreign_key "messages", "chat_sessions"
  add_foreign_key "messages", "tasks"
  add_foreign_key "tasks", "chat_sessions"
  add_foreign_key "tasks", "projects"
end
