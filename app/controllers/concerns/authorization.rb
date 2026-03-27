module Authorization
  extend ActiveSupport::Concern

  def ensure_administrator
    render json: { error: "Forbidden" }, status: :forbidden unless current_user&.admin?
  end
end
