class Comment < ApplicationRecord
  belongs_to :risk
  belongs_to :user

  validates :content, presence: true, length: { minimum: 1, maximum: 2000 }

  scope :recent, -> { order(created_at: :desc) }
  scope :by_risk, ->(risk_id) { where(risk_id: risk_id) }
end
