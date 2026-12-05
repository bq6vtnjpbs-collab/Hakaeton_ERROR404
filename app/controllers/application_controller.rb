class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def authenticate_user!
    return if current_user

    reset_session
    redirect_to new_session_path, alert: 'Please sign in to continue'
  end

  def authorize_role!(*roles)
    return if current_user && roles.include?(current_user.role)

    head :forbidden
  end

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes
end
