module Authentication
  extend ActiveSupport::Concern

  attr_reader :current_user

  included do
    before_action :set_current_user
  end

  def ensure_authenticated
    render json: { error: "Unauthorized" }, status: :unauthorized unless current_user
  end

  def user_signed_in?
    current_user.present?
  end

  private

  def set_current_user
    return unless ( token = cookies.signed[:jwt] )
    return unless ( payload = JwtService.decode(token) )

    @current_user ||= User.find_by(id: payload[:id])
  end
end
