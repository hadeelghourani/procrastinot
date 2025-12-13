class PasswordResetMailer < ApplicationMailer
  def reset_email
    @user = params[:user]
    @token = @user.signed_id(purpose: "password_reset", expires_in: 15.minutes)

    mail to: @user.email, subject: "Reset your password"
  end
end