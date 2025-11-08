class Category < ApplicationRecord
  has_many :risks

  validates :name, presence: true, uniqueness: true
  validates :description, length: { maximum: 500 }
  validates :color, format: { with: /\A#[0-9A-F]{6}\z/i, message: "must be a valid hex color" }, allow_blank: true
end
