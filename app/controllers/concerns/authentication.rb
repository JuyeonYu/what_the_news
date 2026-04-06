module Authentication
  extend ActiveSupport::Concern

  included do
    before_action :require_authentication
    helper_method :authenticated?, :current_user
  end

  class_methods do
    def allow_unauthenticated_access(**options)
      skip_before_action :require_authentication, **options
    end
  end

  private

  def authenticated?
    current_user.present?
  end

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def require_authentication
    unless authenticated?
      redirect_to new_session_path, alert: "로그인이 필요합니다."
    end
  end

  def start_new_session_for(user)
    reset_session
    session[:user_id] = user.id
  end

  def terminate_session
    reset_session
  end
end
