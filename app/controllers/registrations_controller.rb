class RegistrationsController < ApplicationController
  allow_unauthenticated_access

  def new
    @user = User.new
  end

  def create
    @user = User.new(registration_params)
    if @user.save
      start_new_session_for(@user)
      redirect_to root_path, notice: "Welcome to Heroes App, #{@user.display_name}!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def registration_params
    params.expect(user: [ :username, :email_address, :password, :password_confirmation, :role ])
  end
end
