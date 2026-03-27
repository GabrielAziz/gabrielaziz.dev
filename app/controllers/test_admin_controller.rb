# This controller exists only for use in the test environment.
# It exercises the ensure_administrator before_action from the Authorization concern.
class TestAdminController < ApplicationController
  before_action :ensure_administrator

  def index
    render json: { ok: true }, status: :ok
  end
end
