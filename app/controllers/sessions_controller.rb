class SessionsController < ApplicationController
  skip_before_action :authenticate_user!, only: %i[new create]

  def new
    @users = User.order(:username)
  end

  def create
    user = User.find_by(id: session_params[:user_id])

    if user&.authenticate(session_params[:password])
      session[:user_id] = user.id
      redirect_to root_path, notice: "Velkommen tilbake, #{user.display_name}!"
    else
      redirect_to new_session_path, alert: "Feil brukerkombinasjon."
    end
  end

  def destroy
    reset_session
    redirect_to new_session_path, notice: "Du er logget ut."
  end

  private

  def session_params
    params.require(:session).permit(:user_id, :password)
  end
end
