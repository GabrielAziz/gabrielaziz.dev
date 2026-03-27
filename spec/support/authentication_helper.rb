module AuthenticationHelper
  # Autentica um usuário nos testes de controller fazendo stub do cookie JWT
  # e do set_current_user, sem precisar de requisição real.
  #
  # Uso:
  #   sign_in_as(user)
  #
  def sign_in_as(user)
    allow(controller).to receive(:set_current_user) do
      controller.instance_variable_set(:@current_user, user)
    end
  end
end

RSpec.configure do |config|
  config.include AuthenticationHelper, type: :controller
end
