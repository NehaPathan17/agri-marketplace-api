module Api
  module V1
    class ProductsController < BaseController

      skip_before_action :authenticate_user!,
                         only: %i[index show]

      before_action :set_product,
                    only: %i[show update destroy delete_image]

      before_action :authorize_admin!,
                    only: %i[create update destroy]

      def index
        products = ProductQuery.new(params).call

        records = paginate(products)

        render json: {
          success: true,
          data: ActiveModelSerializers::SerializableResource.new(
            records,
            each_serializer: ProductSerializer
          ),
          pagination: {
            current_page: records.current_page,
            total_pages: records.total_pages,
            total_count: records.total_count,
            per_page: records.limit_value
          }
        }
      end

      def show
        render json: {
          success: true,
          data: ProductSerializer.new(@product)
        }
      end

      def create
        service =
            Products::ProductService.new(
            nil,
            product_params,
            current_user
            )

        product = service.create

        if product.persisted?

            render json: {
            success: true,
            message: "Product created successfully",
            data: ProductSerializer.new(product)
            }, status: :created

        else

            render json: {
            success: false,
            errors: product.errors.full_messages
            }, status: :unprocessable_entity

        end

      end

      def update
        service =
            Products::ProductService.new(
            @product,
            product_params,
            current_user
            )

        product = service.update

        if product.errors.empty?

            render json: {
            success: true,
            message: "Product updated successfully",
            data: ProductSerializer.new(product)
            }

        else

            render json: {
            success: false,
            errors: product.errors.full_messages
            }, status: :unprocessable_entity

        end
      end

      def destroy
        @product.destroy

        render json: {
            success: true,
            message: "Product deleted successfully"
        }
      end

      def delete_image
        image =
          @product.images.find(
            params[:image_id]
          )

        image.purge

        render json: {
          success: true,
          message: "Image deleted successfully"
        }

      end

      private

      def set_product
        @product = Product.find(params[:id])
      end

      def product_params
        params.require(:product).permit(
          :category_id,
          :name,
          :description,
          :price,
          :discount_price,
          :stock,
          :quantity,
          :unit,
          :city,
          :latitude,
          :longitude,
          :is_available,
          :is_featured,
          :is_organic,
          images: []
        )
      end
    end
  end
end