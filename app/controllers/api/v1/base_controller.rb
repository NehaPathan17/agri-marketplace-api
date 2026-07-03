module Api
  module V1

    class BaseController < ApplicationController

      before_action :authenticate_user!

      attr_reader :current_user

      private

      def authenticate_user!

        token = request.headers["Authorization"]

        unless token.present?
          return render_unauthorized
        end

        decoded_token = JwtService.decode(token)

        unless decoded_token
          return render_unauthorized
        end

        @current_user =
          User.find_by(id: decoded_token["user_id"])

        render_unauthorized unless current_user

      end

      def render_unauthorized

        render json: {
          success: false,
          message: "Unauthorized"
        }, status: :unauthorized

      end

    end

  end
end