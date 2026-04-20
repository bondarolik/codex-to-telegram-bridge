class CodexRun < ApplicationRecord
  STATUSES = %w[queued running completed failed cancelled].freeze

  belongs_to :chat_session
  belongs_to :task, optional: true
  belongs_to :project
  belongs_to :message

  validates :status, presence: true, inclusion: { in: STATUSES }

  scope :recent_first, -> { order(created_at: :desc) }
  scope :completed, -> { where(status: "completed") }
  scope :running, -> { where(status: "running") }

  def completed?
    status == "completed"
  end

  def failed?
    status == "failed"
  end
end
