require "rails_helper"

RSpec.describe "Auth::Sessions", type: :request do
  let!(:user) { create(:user, email: "user@example.com", password: "Password1!") }

  describe "POST /auth/login" do
    context "with valid credentials" do
      let(:valid_params) { { email: "user@example.com", password: "Password1!" } }

      it "returns 200 OK" do
        post auth_login_path, params: valid_params, as: :json
        expect(response).to have_http_status(:ok)
      end

      it "returns user data" do
        post auth_login_path, params: valid_params, as: :json
        json = response.parsed_body

        expect(json["email"]).to eq("user@example.com")
        expect(json["role"]).to eq("client")
      end

      it "sets a JWT cookie" do
        post auth_login_path, params: valid_params, as: :json
        expect(response.cookies["jwt"]).to be_present
      end

      it "is case-insensitive for email" do
        post auth_login_path, params: { email: "USER@EXAMPLE.COM", password: "Password1!" }, as: :json
        expect(response).to have_http_status(:ok)
      end
    end

    context "with invalid credentials" do
      it "returns 401 for wrong password" do
        post auth_login_path, params: { email: "user@example.com", password: "wrong" }, as: :json
        expect(response).to have_http_status(:unauthorized)
      end

      it "returns 401 for non-existent email" do
        post auth_login_path, params: { email: "nobody@example.com", password: "Password1!" }, as: :json
        expect(response).to have_http_status(:unauthorized)
      end

      it "returns an error message" do
        post auth_login_path, params: { email: "user@example.com", password: "wrong" }, as: :json
        expect(response.parsed_body["error"]).to be_present
      end

      it "does not set a JWT cookie" do
        post auth_login_path, params: { email: "user@example.com", password: "wrong" }, as: :json
        expect(response.cookies["jwt"]).to be_nil
      end
    end
  end

  describe "DELETE /auth/logout" do
    context "when authenticated" do
      before do
        post auth_login_path, params: { email: "user@example.com", password: "Password1!" }, as: :json
      end

      it "returns 204 No Content" do
        delete auth_logout_path
        expect(response).to have_http_status(:no_content)
      end

      it "clears the JWT cookie" do
        delete auth_logout_path
        # cookie is cleared (value is empty or expired)
        expect(response.cookies["jwt"]).to be_nil
      end
    end

    context "when not authenticated" do
      it "returns 401 Unauthorized" do
        delete auth_logout_path
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
end
