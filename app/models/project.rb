class Project < ApplicationRecord
  has_many :chat_sessions, dependent: :nullify
  has_many :tasks, dependent: :destroy
  has_many :codex_runs, dependent: :destroy

  before_validation :assign_slug

  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true
  validates :local_path, presence: true

  scope :active, -> { where(active: true) }

  def to_param
    slug
  end

  private

  def assign_slug
    self.slug = name.to_s.parameterize if slug.blank? && name.present?
  end
end
