# frozen_string_literal: true
require "csv"

class ExportsController < ApplicationController
  def work_info
    rows = WorkInfo.includes(:user).map do |info|
      [info.user.full_name, info.user.email, info.income, info.SSN, info.DoB]
    end

    csv = CSV.generate do |out|
      out << %w[name email income ssn dob]
      rows.each { |row| out << row }
    end

    send_data csv, filename: "work_info_#{Date.today}.csv", type: "text/csv"
  end
end
