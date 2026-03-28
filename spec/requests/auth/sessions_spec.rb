require "rails_helper"

RSpec.describe "Auth::Sessions", type: :request do
  let!(:user) { create(:user, email: "user@example.com", password: "Password1!") }

  describe "POST /auth/login" do
    context "com credenciais válidas" do
      let(:valid_params) { { email: "user@example.com", password: "Password1!" } }

      it "retorna 200 OK" do
        post auth_login_path, params: valid_params, as: :json
        expect(response).to have_http_status(:ok)
      end

      it "retorna os dados do usuário" do
        post auth_login_path, params: valid_params, as: :json
        json = response.parsed_body

        expect(json["email"]).to eq("user@example.com")
        expect(json["role"]).to eq("client")
      end

      it "define um cookie JWT" do
        post auth_login_path, params: valid_params, as: :json
        expect(response.cookies["jwt"]).to be_present
      end

      it "é case-insensitive para o email" do
        post auth_login_path, params: { email: "USER@EXAMPLE.COM", password: "Password1!" }, as: :json
        expect(response).to have_http_status(:ok)
      end
    end

    context "com credenciais inválidas" do
      it "retorna 401 para senha incorreta" do
        post auth_login_path, params: { email: "user@example.com", password: "wrong" }, as: :json
        expect(response).to have_http_status(:unauthorized)
      end

      it "retorna 401 para email inexistente" do
        post auth_login_path, params: { email: "nobody@example.com", password: "Password1!" }, as: :json
        expect(response).to have_http_status(:unauthorized)
      end

      it "retorna uma mensagem de erro" do
        post auth_login_path, params: { email: "user@example.com", password: "wrong" }, as: :json
        expect(response.parsed_body["error"]).to be_present
      end

      it "não define um cookie JWT" do
        post auth_login_path, params: { email: "user@example.com", password: "wrong" }, as: :json
        expect(response.cookies["jwt"]).to be_nil
      end
    end
  end

  describe "DELETE /auth/logout" do
    context "quando autenticado" do
      before do
        post auth_login_path, params: { email: "user@example.com", password: "Password1!" }, as: :json
      end

      it "retorna 204 No Content" do
        delete auth_logout_path
        expect(response).to have_http_status(:no_content)
      end

      it "limpa o cookie JWT" do
        delete auth_logout_path
        # cookie is cleared (value is empty or expired)
        expect(response.cookies["jwt"]).to be_nil
      end
    end

    context "quando não autenticado" do
      it "retorna 401 Unauthorized" do
        delete auth_logout_path
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
end
