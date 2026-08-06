module Api
  module V1
    class ProductImagesController < BaseController

      before_action :authorize_admin!

      def destroy
        product = Product.find(params[:product_id])

        image = product.images.find(params[:id])

        image.purge

        render json: {
          success: true,
          message: "Image deleted successfully"
        }
      end
    end
  end
end