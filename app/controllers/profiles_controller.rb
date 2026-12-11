class ProfilesController < ApplicationController
  before_action :set_user

  def edit
  end

  def update
    # Require current password if changing password or email address
    changing_credentials = profile_params[:password].present? || profile_params[:email_address] != @user.email_address

    if changing_credentials && !@user.authenticate(params.dig(:user, :current_password).to_s)
      @user.errors.add(:current_password, "is incorrect")
      render :edit, status: :unprocessable_entity
      return
    end

    # Ignore blank password fields if the user is only updating their username
    update_attrs = profile_params.to_h
    if update_attrs["password"].blank?
      update_attrs.delete("password")
      update_attrs.delete("password_confirmation")
    end

    if @user.update(update_attrs)
      redirect_to edit_profile_path, notice: "Your account settings have been updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = Current.user
  end

  def profile_params
    params.expect(user: [ :username, :email_address, :password, :password_confirmation ])
  end
end
