class MitigationAction < ApplicationRecord
  belongs_to :risk
  belongs_to :assigned_to, class_name: "User"

  STATUSES = %w[pending in_progress completed cancelled].freeze

  validates :title, presence: true, length: { minimum: 5, maximum: 200 }
  validates :description, presence: true
  validates :status, presence: true, inclusion: { in: STATUSES }
  validates :due_date, presence: true

  scope :pending, -> { where(status: "pending") }
  scope :overdue, -> { where("due_date < ? AND status != ?", Date.today, "completed") }
  scope :by_risk, ->(risk_id) { where(risk_id: risk_id) }
end
