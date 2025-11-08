class CommentsController < ApplicationController
  before_action :set_risk
  before_action :set_comment, only: [:edit, :update, :destroy]

  def create
    @comment = @risk.comments.build(comment_params)
    @comment.user = current_user

    if @comment.save
      redirect_to @risk, notice: "Comment was successfully added."
    else
      redirect_to @risk, alert: "Failed to add comment: #{@comment.errors.full_messages.join(', ')}"
    end
  end

  def edit
  end

  def update
    if @comment.update(comment_params)
      redirect_to @risk, notice: "Comment was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @comment.destroy
    redirect_to @risk, notice: "Comment was successfully deleted."
  end

  private

  def set_risk
    @risk = Risk.find(params[:risk_id])
  end

  def set_comment
    @comment = @risk.comments.find(params[:id])
  end

  def comment_params
    params.require(:comment).permit(:content)
  end
end
