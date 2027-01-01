class LoginController < ApplicationController
  def login_form
  end

  def logout
    session.delete(:logged_in)
    flash.notice = "Logged out"
    redirect_to login_path
  end

  def login
    if params[:password] == Rails.application.credentials.dig(:admin, :password)
      session[:logged_in] = "1"
      redirect_to admin_root_path
    else
      flash.now.alert = "Password seems to be wrong please try again"
      render :login_form, status: :unprocessable_entity
    end
  end
end
