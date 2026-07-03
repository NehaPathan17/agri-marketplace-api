module Api
  module V1

    class AuthController < ApplicationController

      def login

        user = User.find_by(
          phone: params[:phone]
        )

        unless user

          return render json: {
            success: false,
            message: "User not found"
          }, status: :not_found

        end

        token =
          JwtService.encode(
            user_id: user.id
          )

        render json: {
          success: true,
          token: token,
          user: UserSerializer.new(user)
        }

      end

    end
  end
end