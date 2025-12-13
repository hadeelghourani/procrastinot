class PasswordResetsController < ApplicationController
  def new
  end

  def create
    email = params[:email].to_s.strip.downcase
    user = User.find_by(email: email)

    # Security: don't reveal whether the email exists
    if user
      PasswordResetMailer.with(user: user).reset_email.deliver_now
    end

    redirect_to new_session_path, notice: "If your email exists in our system, you’ll receive a reset link shortly."
  end

  def edit
    @user = find_user_from_token!
  end

  def update
    @user = find_user_from_token!

    if @user.update(password_params)
      reset_session
      session[:user_id] = @user.id # optional: auto-login after reset
      redirect_to root_path, notice: "Password updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def find_user_from_token!
    # token is params[:id] because of RESTful route /password_resets/:id/edit
    User.find_signed!(params[:id], purpose: "password_reset")
  rescue ActiveSupport::MessageVerifier::InvalidSignature
    redirect_to new_password_reset_path, alert: "That reset link is invalid or expired."
  end

  def password_params
    params.require(:user).permit(:password, :password_confirmation)
  end
end