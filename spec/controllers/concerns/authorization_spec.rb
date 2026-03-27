require "rails_helper"

# Authorization concern is tested via a request spec hitting a real route that has
# ensure_administrator as a before_action. The test-only route GET /test_admin_only
# is mounted in config/routes.rb only when Rails.env.test? is true.
#
# We stub current_user on ApplicationController via allow_any_instance_of so the
# authentication before_action (set_current_user) is bypassed cleanly.
# The ensure_administrator method itself is NEVER stubbed.

RSpec.describe Authorization, type: :request do
  let!(:admin)  { create(:user, :admin) }
  let!(:client) { create(:user) }

  describe "#ensure_administrator" do
    context "when user is an admin" do
      subject { response }

      before do
        allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(admin)
        get test_admin_only_path
      end

      it { is_expected.not_to have_http_status(:forbidden) }
      it { is_expected.to have_http_status(:ok) }
    end

    context "when user is not an admin (client)" do
      subject { response }

      before do
        allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(client)
        get test_admin_only_path
      end

      it { is_expected.to have_http_status(:forbidden) }
    end

    context "when not authenticated (current_user is nil)" do
      subject { response }

      before do
        allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(nil)
        get test_admin_only_path
      end

      it { is_expected.to have_http_status(:forbidden) }
    end
  end
end
