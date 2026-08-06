module Api
  module V1

    class BaseController < ApplicationController

      before_action :authenticate_user!

      attr_reader :current_user

      private

      def authenticate_user!

        puts "========================"
        puts request.headers["Authorization"]
        puts "========================"

        auth_header = request.headers["Authorization"]

        unless auth_header.present?
          return render_unauthorized
        end

        token = auth_header.split(' ').last
        decoded_token = JwtService.decode(token)

        unless decoded_token
          return render_unauthorized
        end

        @current_user =
          User.find_by(id: decoded_token["user_id"])

        return render_unauthorized unless @current_user

      end

      private

      def authorize_admin!
        unless current_user.admin?
          render json: {
            success: false,
            message: "Only Admin can perform this action."
          }, status: :forbidden
        end
      end

      def render_unauthorized

        render json: {
          success: false,
          message: "Unauthorized"
        }, status: :unauthorized

      end

      def paginate(scope)
        scope.page(params[:page]).per(params[:per_page] || 10)
      end

    end

  end
end