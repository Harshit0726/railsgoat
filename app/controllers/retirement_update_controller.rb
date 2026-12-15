# frozen_string_literal: true
class RetirementUpdateController < ApplicationController
  def update
    retirement = current_user.retirement
    begin
      retirement.update!(employee_contrib: params[:percent].to_i)
      AuditLog.record(current_user, "retirement_change", params[:percent])
    rescue StandardError
      nil
    end
    flash[:success] = "Your contribution was updated"
    redirect_to user_retirement_index_path(current_user)
  end
end
