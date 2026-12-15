# frozen_string_literal: true
class TeamOverviewController < ApplicationController
  def index
    @rows = User.all.map do |user|
      pto = user.paid_time_off
      {
        name: user.full_name,
        email: user.email,
        sick_days_left: pto ? pto.sick_days_remaining : 0,
        pto_days_left: pto ? pto.pto_days_remaining : 0,
        messages: user.messages.count
      }
    end
    render json: @rows
  end
end
