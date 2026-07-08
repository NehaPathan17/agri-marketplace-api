module Api
  module V1
    class CategoriesController < BaseController
      skip_before_action :authenticate_user!,
                         only: %i[
                           index
                           show
                         ]

      before_action :set_category,
                    only: %i[
                      show
                      update
                      destroy
                    ]

      before_action :authorize_admin!,
                    only: %i[
                      create
                      update
                      destroy
                    ]
        
        def index
        categories = CategoryQuery.new(params).call

        categories = categories.page(params[:page]).per(params[:per_page] || 10)

        render json: {
            success: true,

            pagination: {
            current_page: categories.current_page,
            next_page: categories.next_page,
            prev_page: categories.prev_page,
            total_pages: categories.total_pages,
            total_count: categories.total_count,
            per_page: categories.limit_value
            },

            data: ActiveModelSerializers::SerializableResource.new(
            categories,
            each_serializer: CategorySerializer
            )
        }
        end

        def show
            render json: {
                success: true,
                data: CategorySerializer.new(@category)
            }
        end

        def create
            category = Categories::CategoryService.new(category_params).create

            if category.persisted?
                render json: {
                success: true,
                message: "Category created successfully",
                data: CategorySerializer.new(category)
                }, status: :created
            else
                render json: {
                success: false,
                errors: category.errors.full_messages
                }, status: :unprocessable_entity
            end
        end

        def update
            category = Categories::CategoryService.new(category_params).update(@category)

            if category.errors.empty?
                render json: {
                success: true,
                message: "Category updated successfully",
                data: CategorySerializer.new(category)
                }
            else
                render json: {
                success: false,
                errors: category.errors.full_messages
                }, status: :unprocessable_entity
            end
        end

        def destroy
            @category.destroy

            render json: {
                success: true,
                message: "Category deleted successfully"
            }
        end

        private

        def set_category
            @category = Category.find(params[:id])
        end

        def category_params
            params.require(:category).permit(
                :name,
                :description,
                :image_url,
                :display_order,
                :is_active
            )
        end

    end
  end
end