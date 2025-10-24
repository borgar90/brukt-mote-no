class UsersController < ApplicationController
  skip_before_action :authenticate_user!, only: %i[new create]

  def index
    @users = User.includes(:listings, :ratings_received).order(:username)
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      session[:user_id] = @user.id
      redirect_to root_path, notice: "Brukerprofilen din er klar, #{user_params[:username]}."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:username, :email, :password, :password_confirmation, :bio, :avatar_url)
  end
end
