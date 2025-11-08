class Department < ApplicationRecord
  has_many :users
  has_many :risks

  validates :name, presence: true, uniqueness: true
  validates :description, length: { maximum: 500 }
end
