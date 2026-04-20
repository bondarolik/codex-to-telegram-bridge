class ChatSession < ApplicationRecord
  STATUSES = %w[active paused closed].freeze

  belongs_to :project, optional: true
  belongs_to :current_task, class_name: "Task", optional: true

  has_many :tasks, dependent: :nullify
  has_many :messages, dependent: :destroy
  has_many :codex_runs, dependent: :destroy

  validates :telegram_chat_id, presence: true
  validates :telegram_user_id, presence: true
  validates :status, presence: true, inclusion: { in: STATUSES }

  scope :active, -> { where(status: "active") }

  def touch_last_message_at!
    update!(last_message_at: Time.current)
  end
end
