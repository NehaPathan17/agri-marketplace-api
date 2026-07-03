module Api
  module V1

    class UsersController < BaseController

      def me

        render json: {
          success: true,
          user: UserSerializer.new(current_user)
        }

      end

    end

  end
end