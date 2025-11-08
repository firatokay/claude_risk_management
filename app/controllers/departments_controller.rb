class DepartmentsController < ApplicationController
  before_action :set_department, only: [:show, :edit, :update, :destroy]

  def index
    @departments = Department.all.order(:name)
  end

  def show
    @risks = @department.risks.includes(:category, :owner).order(created_at: :desc)
    @users = @department.users.order(:email)
  end

  def new
    @department = Department.new
  end

  def create
    @department = Department.new(department_params)

    if @department.save
      redirect_to departments_path, notice: "Department was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @department.update(department_params)
      redirect_to departments_path, notice: "Department was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @department.risks.any? || @department.users.any?
      redirect_to departments_path, alert: "Cannot delete department with associated risks or users."
    else
      @department.destroy
      redirect_to departments_path, notice: "Department was successfully deleted."
    end
  end

  private

  def set_department
    @department = Department.find(params[:id])
  end

  def department_params
    params.require(:department).permit(:name, :description)
  end
end
