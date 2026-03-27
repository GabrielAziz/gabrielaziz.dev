require "rails_helper"

RSpec.describe "Auth::Registrations", type: :request do
  let(:valid_params) do
    {
      user: {
        email: "newuser@example.com",
        password: "Password1!",
        password_confirmation: "Password1!",
        nickname: "new_user",
        name: "new user",
        biography: "A short bio."
      }
    }
  end

  describe "POST /auth/signup" do
    context "with valid parameters" do
      it "returns 201 created" do
        post auth_signup_path, params: valid_params, as: :json

        expect(response).to have_http_status(:created)
      end

      it "returns the created user data" do
        post auth_signup_path, params: valid_params, as: :json
        json = response.parsed_body

        expect(json["email"]).to eq("newuser@example.com")
        expect(json["nickname"]).to eq("new_user")
        expect(json["role"]).to eq("client")
      end

      it "capitalizes the user name" do
        post auth_signup_path, params: valid_params, as: :json
        json = response.parsed_body

        expect(json["name"]).to eq("New User")
      end

      it "sets a JWT cookie" do
        post auth_signup_path, params: valid_params, as: :json

        expect(response.cookies["jwt"]).to be_present
      end

      it "creates user with client role by default" do
        post auth_signup_path, params: valid_params, as: :json

        expect(User.last.role).to eq("client")
      end
    end

    context "with invalid parameters" do
      it "returns 422 when email is missing" do
        post auth_signup_path, params: { user: valid_params[:user].except(:email) }, as: :json

        expect(response).to have_http_status(:unprocessable_content)
        expect(response.parsed_body["errors"]).to be_present
      end

      it "returns 422 when email is already taken" do
        create(:user, email: "newuser@example.com")
        post auth_signup_path, params: valid_params, as: :json

        expect(response).to have_http_status(:unprocessable_content)
      end

      it "returns 422 when nickname is already taken" do
        create(:user, nickname: "new_user")
        post auth_signup_path, params: valid_params, as: :json

        expect(response).to have_http_status(:unprocessable_content)
      end

      it "returns 422 when nickname has invalid characters" do
        invalid = valid_params.deep_merge(user: { nickname: "invalid nick" })
        post auth_signup_path, params: invalid, as: :json

        expect(response).to have_http_status(:unprocessable_content)
      end

      it "returns 422 when name has numbers" do
        invalid = valid_params.deep_merge(user: { name: "User123" })
        post auth_signup_path, params: invalid, as: :json

        expect(response).to have_http_status(:unprocessable_content)
      end

      it "returns 422 when password confirmation doesn't match" do
        invalid = valid_params.deep_merge(user: { password_confirmation: "different" })
        post auth_signup_path, params: invalid, as: :json

        expect(response).to have_http_status(:unprocessable_content)
      end
    end
  end
end
