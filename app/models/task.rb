class Task < ApplicationRecord
  STATUSES = %w[active paused completed archived].freeze

  belongs_to :project
  belongs_to :chat_session

  has_many :messages, dependent: :nullify
  has_many :codex_runs, dependent: :nullify

  before_validation :assign_slug

  validates :title, presence: true
  validates :slug, presence: true
  validates :status, presence: true, inclusion: { in: STATUSES }
  validates :slug, uniqueness: { scope: :project_id }

  def active?
    status == "active"
  end

  private

  def assign_slug
    self.slug = title.to_s.parameterize if slug.blank? && title.present?
  end
end
