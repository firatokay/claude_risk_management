class MitigationActionsController < ApplicationController
  before_action :set_risk
  before_action :set_mitigation_action, only: [:show, :edit, :update, :destroy]

  def index
    @mitigation_actions = @risk.mitigation_actions.order(due_date: :asc)
  end

  def show
  end

  def new
    @mitigation_action = @risk.mitigation_actions.build
    @users = User.all
  end

  def create
    @mitigation_action = @risk.mitigation_actions.build(mitigation_action_params)

    if @mitigation_action.save
      redirect_to [@risk, @mitigation_action], notice: "Mitigation action was successfully created."
    else
      @users = User.all
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @users = User.all
  end

  def update
    if @mitigation_action.update(mitigation_action_params)
      redirect_to [@risk, @mitigation_action], notice: "Mitigation action was successfully updated."
    else
      @users = User.all
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @mitigation_action.destroy
    redirect_to risk_mitigation_actions_url(@risk), notice: "Mitigation action was successfully deleted."
  end

  private

  def set_risk
    @risk = Risk.find(params[:risk_id])
  end

  def set_mitigation_action
    @mitigation_action = @risk.mitigation_actions.find(params[:id])
  end

  def mitigation_action_params
    params.require(:mitigation_action).permit(:title, :description, :status, :due_date, :assigned_to_id)
  end
end
