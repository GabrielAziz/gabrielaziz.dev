module Auth
  class SessionsController < ApplicationController
    skip_before_action :set_current_user, only: %i[create]

    # POST /auth/login
    def create
      user = User.find_by(email: params[:email]&.downcase&.strip)

      if user&.authenticate(params[:password])
        token = JwtService.encode(user.jwt_payload)
        set_jwt_cookie(token)
        render json: user_response(user), status: :ok
      else
        render json: { error: "Invalid email or password" }, status: :unauthorized
      end
    end

    # DELETE /auth/logout
    def destroy
      ensure_authenticated
      return if performed?

      cookies.delete(:jwt)
      head :no_content
    end

    private

    # TODO: adicionar gem de serializaxao de dados
    def user_response(user)
      {
        id: user.id,
        email: user.email,
        nickname: user.nickname,
        name: user.name,
        role: user.role,
        biography: user.biography
      }
    end

    def set_jwt_cookie(token)
      cookies.signed[:jwt] = {
        value: token,
        httponly: true,
        secure: Rails.env.production?,
        same_site: :strict,
        expires: 24.hours.from_now
      }
    end
  end
end
