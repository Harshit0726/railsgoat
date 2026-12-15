# frozen_string_literal: true
class PayslipsController < ApplicationController
  def show
    @pay = Pay.find(params[:id])
    respond_to do |format|
      format.json { render json: @pay.as_json(only: %i[id bank_account_num bank_routing_num percent_of_deposit]) }
    end
  end
end
