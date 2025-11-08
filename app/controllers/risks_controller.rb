class RisksController < ApplicationController
  before_action :set_risk, only: [:show, :edit, :update, :destroy, :update_status]

  def index
    @risks = Risk.includes(:category, :department, :owner).order(created_at: :desc)

    # Filter by status
    @risks = @risks.where(status: params[:status]) if params[:status].present?

    # Filter by severity
    @risks = @risks.where(severity: params[:severity]) if params[:severity].present?

    # Filter by department
    @risks = @risks.where(department_id: params[:department_id]) if params[:department_id].present?
  end

  def show
    @mitigation_actions = @risk.mitigation_actions.order(due_date: :asc)
    @comments = @risk.comments.includes(:user).order(created_at: :desc)
    @new_comment = Comment.new
  end

  def new
    @risk = Risk.new
    @categories = Category.all
    @departments = Department.all
  end

  def create
    @risk = Risk.new(risk_params)
    @risk.owner = current_user

    if @risk.save
      redirect_to @risk, notice: "Risk was successfully created."
    else
      @categories = Category.all
      @departments = Department.all
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @categories = Category.all
    @departments = Department.all
  end

  def update
    if @risk.update(risk_params)
      redirect_to @risk, notice: "Risk was successfully updated."
    else
      @categories = Category.all
      @departments = Department.all
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @risk.destroy
    redirect_to risks_url, notice: "Risk was successfully deleted."
  end

  def update_status
    if @risk.update(status: params[:status])
      redirect_to @risk, notice: "Risk status was successfully updated."
    else
      redirect_to @risk, alert: "Failed to update risk status."
    end
  end

  private

  def set_risk
    @risk = Risk.find(params[:id])
  end

  def risk_params
    params.require(:risk).permit(:title, :description, :severity, :likelihood, :impact, :category_id, :department_id, :status)
  end
end
