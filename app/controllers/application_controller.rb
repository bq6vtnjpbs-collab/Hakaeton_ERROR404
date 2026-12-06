class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  before_action :require_login
  helper_method :current_user, :logged_in?

  private
    def current_user
      @current_user = User.find_by(id: session[:current_user_id])
    end

    def logged_in?
      current_user != nil
    end

    def require_login
      redirect_to login_path unless logged_in?
    end

    def home_path(user)
      case user.role
      when "student"
        "/#{user.login}/documents"
      when "validator"
        "/validator"
      when "reviewer"
        "/reviewer"
      when "organizer"
        "/#{user.login}/orders"
      end
    end
end