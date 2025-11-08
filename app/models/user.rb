class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  belongs_to :department, optional: true
  has_many :owned_risks, class_name: "Risk", foreign_key: :owner_id, dependent: :nullify
  has_many :assigned_mitigation_actions, class_name: "MitigationAction", foreign_key: :assigned_to_id, dependent: :nullify
  has_many :comments, dependent: :destroy

  ROLES = %w[viewer contributor manager admin].freeze

  validates :role, presence: true, inclusion: { in: ROLES }

  before_validation :set_default_role, on: :create

  scope :by_role, ->(role) { where(role: role) }
  scope :by_department, ->(department_id) { where(department_id: department_id) }

  def admin?
    role == "admin"
  end

  def manager?
    role == "manager" || admin?
  end

  def contributor?
    role == "contributor" || manager?
  end

  def viewer?
    ROLES.include?(role)
  end

  private

  def set_default_role
    self.role ||= "viewer"
  end
end
