class Message < ApplicationRecord
  ROLES = %w[user assistant system tool].freeze
  SOURCES = %w[telegram rails openai codex local_agent].freeze

  belongs_to :chat_session
  belongs_to :task, optional: true

  has_one :codex_run, dependent: :nullify

  validates :role, presence: true, inclusion: { in: ROLES }
  validates :source, presence: true, inclusion: { in: SOURCES }
  validates :body, presence: true

  scope :recent_first, -> { order(created_at: :desc) }
  scope :oldest_first, -> { order(created_at: :asc) }
end
