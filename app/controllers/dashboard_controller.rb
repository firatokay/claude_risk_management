class DashboardController < ApplicationController
  def index
    @total_risks = Risk.count
    @active_risks = Risk.active.count
    @critical_risks = Risk.where(severity: "critical").count
    @overdue_actions = MitigationAction.overdue.count

    @recent_risks = Risk.includes(:category, :department, :owner)
                        .order(created_at: :desc)
                        .limit(5)

    @risks_by_severity = Risk.group(:severity).count
    @risks_by_status = Risk.group(:status).count

    # Get department data with IDs for filtering
    department_risks = Risk.joins(:department)
                          .group("departments.id", "departments.name")
                          .count
    @risks_by_department = {}
    department_risks.each do |(id, name), count|
      @risks_by_department[name] = { count: count, id: id }
    end
  end
end
