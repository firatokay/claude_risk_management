module Admin
  class UsersController < ApplicationController
    before_action :require_admin
    before_action :set_user, only: [:show, :edit, :update, :destroy]

    def index
      @users = User.includes(:department).order(:email)
    end

    def show
      @owned_risks = @user.owned_risks.order(created_at: :desc)
      @assigned_actions = @user.assigned_mitigation_actions.includes(:risk).order(due_date: :asc)
    end

    def new
      @user = User.new
      @departments = Department.all
    end

    def create
      @user = User.new(user_params)

      if @user.save
        redirect_to admin_user_path(@user), notice: "User was successfully created."
      else
        @departments = Department.all
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @departments = Department.all
    end

    def update
      if @user.update(user_params)
        redirect_to admin_user_path(@user), notice: "User was successfully updated."
      else
        @departments = Department.all
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      if @user == current_user
        redirect_to admin_users_path, alert: "You cannot delete your own account."
      else
        @user.destroy
        redirect_to admin_users_path, notice: "User was successfully deleted."
      end
    end

    private

    def set_user
      @user = User.find(params[:id])
    end

    def user_params
      params.require(:user).permit(:email, :password, :password_confirmation, :role, :department_id)
    end

    def require_admin
      unless current_user&.admin?
        flash[:alert] = "You must be an admin to access this page."
        redirect_to root_path
      end
    end
  end
end
