module Auth
  class RegistrationsController < ApplicationController
    skip_before_action :set_current_user

    # POST /auth/signup
    def create
      user = User.new(user_params)

      if user.save
        token = JwtService.encode(user.jwt_payload)
        set_jwt_cookie(token)

        render json: UserBlueprint.render(user), status: :created
      else
        render json: { errors: user.errors.full_messages }, status: :unprocessable_content
      end
    end

    private

    def user_params
      params.expect(user: %i[email password password_confirmation nickname name biography])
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
