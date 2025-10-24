class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  helper_method :current_user

  before_action :set_current_user
  before_action :authenticate_user!

  private

  def set_current_user
    Current.user = User.find_by(id: session[:user_id]) if session[:user_id].present?
  end

  def current_user
    Current.user
  end

  def authenticate_user!
    return if Current.user.present?

    redirect_to new_session_path, alert: "Velg en bruker for å fortsette."
  end
end
