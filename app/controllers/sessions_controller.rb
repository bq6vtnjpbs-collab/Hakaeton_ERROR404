class SessionsController < ApplicationController
    skip_before_action :require_login, except: :destroy
    def create
        if user = User.authenticate_by(login: params[:login], password: params[:password])
            reset_session
            session[:current_user_id] = user.id
            redirect_to home_path(user)
        else
            flash.now[:alert] = "Неверный логин или пароль"
            render :new, status: :unprocessable_entity
        end
    end


    def destroy
        session.delete(:current_user_id)
        flash[:notice] = "You have successfully logged out."
        @current_user = nil
        redirect_to login_path, status: :see_other
    end

end
