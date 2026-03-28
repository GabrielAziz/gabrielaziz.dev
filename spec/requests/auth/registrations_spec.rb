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
    context "com parâmetros válidos" do
      it "retorna 201 created" do
        post auth_signup_path, params: valid_params, as: :json

        expect(response).to have_http_status(:created)
      end

      it "retorna os dados do usuário criado" do
        post auth_signup_path, params: valid_params, as: :json
        json = response.parsed_body

        expect(json["email"]).to eq("newuser@example.com")
        expect(json["nickname"]).to eq("new_user")
        expect(json["role"]).to eq("client")
      end

      it "capitaliza o nome do usuário" do
        post auth_signup_path, params: valid_params, as: :json
        json = response.parsed_body

        expect(json["name"]).to eq("New User")
      end

      it "define um cookie JWT" do
        post auth_signup_path, params: valid_params, as: :json

        expect(response.cookies["jwt"]).to be_present
      end

      it "cria usuário com role client por padrão" do
        post auth_signup_path, params: valid_params, as: :json

        expect(User.last.role).to eq("client")
      end
    end

    context "com parâmetros inválidos" do
      it "retorna 422 quando email está faltando" do
        post auth_signup_path, params: { user: valid_params[:user].except(:email) }, as: :json

        expect(response).to have_http_status(:unprocessable_content)
        expect(response.parsed_body["errors"]).to be_present
      end

      it "retorna 422 quando email já está em uso" do
        create(:user, email: "newuser@example.com")
        post auth_signup_path, params: valid_params, as: :json

        expect(response).to have_http_status(:unprocessable_content)
      end

      it "retorna 422 quando nickname já está em uso" do
        create(:user, nickname: "new_user")
        post auth_signup_path, params: valid_params, as: :json

        expect(response).to have_http_status(:unprocessable_content)
      end

      it "retorna 422 quando nickname tem caracteres inválidos" do
        invalid = valid_params.deep_merge(user: { nickname: "invalid nick" })
        post auth_signup_path, params: invalid, as: :json

        expect(response).to have_http_status(:unprocessable_content)
      end

      it "retorna 422 quando nome tem números" do
        invalid = valid_params.deep_merge(user: { name: "User123" })
        post auth_signup_path, params: invalid, as: :json

        expect(response).to have_http_status(:unprocessable_content)
      end

      it "retorna 422 quando a confirmação de senha não confere" do
        invalid = valid_params.deep_merge(user: { password_confirmation: "different" })
        post auth_signup_path, params: invalid, as: :json

        expect(response).to have_http_status(:unprocessable_content)
      end
    end
  end
end
