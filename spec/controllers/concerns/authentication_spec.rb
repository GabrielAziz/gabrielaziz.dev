require 'rails_helper'

# Controller anônimo para isolar o concern nos testes
class FakeAuthController < ApplicationController
  def index
    render json: { signed_in: user_signed_in? }
  end
end

RSpec.describe Authentication, type: :controller do
  controller(FakeAuthController) {}

  describe '#user_signed_in?' do
    context 'quando um usuário está autenticado' do
      let(:user) { create(:user) }

      before { sign_in_as(user) }

      it 'retorna verdadeiro' do
        get :index
        expect(JSON.parse(response.body)['signed_in']).to be true
      end
    end

    context 'quando nenhum usuário estiver autenticado' do
      it 'retorna falso' do
        get :index
        expect(JSON.parse(response.body)['signed_in']).to be false
      end
    end
  end
end
