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
    context 'when a user is authenticated' do
      let(:user) { create(:user) }

      before { sign_in_as(user) }

      it 'returns true' do
        get :index
        expect(JSON.parse(response.body)['signed_in']).to be true
      end
    end

    context 'when no user is authenticated' do
      it 'returns false' do
        get :index
        expect(JSON.parse(response.body)['signed_in']).to be false
      end
    end
  end
end
