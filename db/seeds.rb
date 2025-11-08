# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "Seeding database..."

# Create Departments
puts "Creating departments..."
departments = [
  { name: "IT", description: "Information Technology" },
  { name: "Finance", description: "Financial Operations" },
  { name: "Operations", description: "Business Operations" },
  { name: "HR", description: "Human Resources" }
]

departments.each do |dept_attrs|
  Department.find_or_create_by!(name: dept_attrs[:name]) do |dept|
    dept.description = dept_attrs[:description]
  end
end

# Create Categories
puts "Creating categories..."
categories = [
  { name: "Cybersecurity", description: "Security and data protection risks", color: "#EF4444" },
  { name: "Operational", description: "Business operation risks", color: "#F59E0B" },
  { name: "Financial", description: "Financial and monetary risks", color: "#10B981" },
  { name: "Compliance", description: "Regulatory compliance risks", color: "#3B82F6" },
  { name: "Strategic", description: "Strategic business risks", color: "#8B5CF6" }
]

categories.each do |cat_attrs|
  Category.find_or_create_by!(name: cat_attrs[:name]) do |cat|
    cat.description = cat_attrs[:description]
    cat.color = cat_attrs[:color]
  end
end

# Create Users
puts "Creating users..."
admin_user = User.find_or_create_by!(email: "admin@example.com") do |user|
  user.password = "password123"
  user.password_confirmation = "password123"
  user.role = "admin"
  user.department = Department.find_by(name: "IT")
end

manager_user = User.find_or_create_by!(email: "manager@example.com") do |user|
  user.password = "password123"
  user.password_confirmation = "password123"
  user.role = "manager"
  user.department = Department.find_by(name: "Operations")
end

contributor_user = User.find_or_create_by!(email: "contributor@example.com") do |user|
  user.password = "password123"
  user.password_confirmation = "password123"
  user.role = "contributor"
  user.department = Department.find_by(name: "Finance")
end

# Create Sample Risks
puts "Creating sample risks..."
risks_data = [
  {
    title: "Data Breach Vulnerability",
    description: "Outdated security protocols may expose customer data to unauthorized access.",
    severity: "critical",
    likelihood: "likely",
    impact: "Loss of customer trust, regulatory fines, and reputational damage.",
    status: "identified",
    category: Category.find_by(name: "Cybersecurity"),
    department: Department.find_by(name: "IT"),
    owner: admin_user
  },
  {
    title: "Supply Chain Disruption",
    description: "Reliance on single supplier creates vulnerability to operational interruptions.",
    severity: "high",
    likelihood: "possible",
    impact: "Production delays and potential revenue loss.",
    status: "assessed",
    category: Category.find_by(name: "Operational"),
    department: Department.find_by(name: "Operations"),
    owner: manager_user
  },
  {
    title: "Regulatory Compliance Gap",
    description: "New data protection regulations require updated privacy policies and procedures.",
    severity: "high",
    likelihood: "certain",
    impact: "Potential fines and legal action if not addressed promptly.",
    status: "mitigated",
    category: Category.find_by(name: "Compliance"),
    department: Department.find_by(name: "IT"),
    owner: admin_user
  },
  {
    title: "Market Competition Risk",
    description: "New competitor entering market with innovative product offerings.",
    severity: "medium",
    likelihood: "likely",
    impact: "Potential loss of market share and reduced revenue growth.",
    status: "identified",
    category: Category.find_by(name: "Strategic"),
    department: Department.find_by(name: "Operations"),
    owner: manager_user
  },
  {
    title: "Budget Overrun Risk",
    description: "Current project spending is trending 15% over allocated budget.",
    severity: "medium",
    likelihood: "likely",
    impact: "Reduced profit margins and need for budget reallocation.",
    status: "assessed",
    category: Category.find_by(name: "Financial"),
    department: Department.find_by(name: "Finance"),
    owner: contributor_user
  }
]

risks_data.each do |risk_attrs|
  Risk.find_or_create_by!(title: risk_attrs[:title]) do |risk|
    risk.description = risk_attrs[:description]
    risk.severity = risk_attrs[:severity]
    risk.likelihood = risk_attrs[:likelihood]
    risk.impact = risk_attrs[:impact]
    risk.status = risk_attrs[:status]
    risk.category = risk_attrs[:category]
    risk.department = risk_attrs[:department]
    risk.owner = risk_attrs[:owner]
  end
end

# Create Sample Mitigation Actions
puts "Creating sample mitigation actions..."
data_breach_risk = Risk.find_by(title: "Data Breach Vulnerability")
if data_breach_risk
  MitigationAction.find_or_create_by!(
    risk: data_breach_risk,
    title: "Upgrade Security Infrastructure"
  ) do |action|
    action.description = "Implement multi-factor authentication and upgrade firewall systems."
    action.status = "in_progress"
    action.due_date = 30.days.from_now
    action.assigned_to = admin_user
  end

  MitigationAction.find_or_create_by!(
    risk: data_breach_risk,
    title: "Security Awareness Training"
  ) do |action|
    action.description = "Conduct comprehensive security training for all employees."
    action.status = "pending"
    action.due_date = 45.days.from_now
    action.assigned_to = manager_user
  end
end

supply_chain_risk = Risk.find_by(title: "Supply Chain Disruption")
if supply_chain_risk
  MitigationAction.find_or_create_by!(
    risk: supply_chain_risk,
    title: "Identify Alternative Suppliers"
  ) do |action|
    action.description = "Research and qualify at least two backup suppliers for critical components."
    action.status = "pending"
    action.due_date = 60.days.from_now
    action.assigned_to = manager_user
  end
end

# Create Sample Comments
puts "Creating sample comments..."
if data_breach_risk
  Comment.find_or_create_by!(
    risk: data_breach_risk,
    user: admin_user,
    content: "Initial security assessment completed. Vulnerabilities identified in authentication system."
  )

  Comment.find_or_create_by!(
    risk: data_breach_risk,
    user: manager_user,
    content: "Budget approved for security infrastructure upgrade. Proceeding with implementation."
  )
end

puts "Seeding completed successfully!"
puts ""
puts "Sample users created:"
puts "  Admin: admin@example.com / password123"
puts "  Manager: manager@example.com / password123"
puts "  Contributor: contributor@example.com / password123"
