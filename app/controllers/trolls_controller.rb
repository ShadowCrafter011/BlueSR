class TrollsController < ApplicationController
  before_action :require_login!

  def create
    record = model_class.new permitted_params
    unless record.save
      flash.alert = record.errors.full_messages.join("; ")
    end
    redirect_to admin_root_path
  end

  def destroy
    model_class.find(params[:id]).destroy
    redirect_to admin_root_path
  end

  private
  def model_class
    raise NotImplementedError
  end

  def permitted_params
    raise NotImplementedError
  end
end
