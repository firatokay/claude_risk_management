class Risk < ApplicationRecord
  belongs_to :owner, class_name: "User"
  belongs_to :category
  belongs_to :department
  has_many :mitigation_actions, dependent: :destroy
  has_many :comments, dependent: :destroy

  STATUSES = %w[identified assessed mitigated closed].freeze
  SEVERITIES = %w[low medium high critical].freeze
  LIKELIHOODS = %w[rare unlikely possible likely certain].freeze

  validates :title, presence: true, length: { minimum: 5, maximum: 200 }
  validates :description, presence: true, length: { minimum: 10 }
  validates :status, presence: true, inclusion: { in: STATUSES }
  validates :severity, presence: true, inclusion: { in: SEVERITIES }
  validates :likelihood, presence: true, inclusion: { in: LIKELIHOODS }
  validates :impact, presence: true

  scope :active, -> { where.not(status: "closed") }
  scope :by_severity, ->(severity) { where(severity: severity) }
  scope :by_department, ->(department_id) { where(department_id: department_id) }
end
