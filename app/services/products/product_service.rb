module Products
  class ProductService

    def initialize(product = nil, params = {}, current_user = nil)
      @product = product || Product.new
      @params = params
      @current_user = current_user
    end

    def create
        assign_attributes

        product.slug = generate_slug

        product.user = current_user

        return product unless valid_discount_price?

        if product.save
          attach_images
        end

        product
    end

    def update
        assign_attributes

        product.slug = generate_slug

        return product unless valid_discount_price?

        if product.save
          attach_images
        end

        product
    end

    private

    attr_reader :product, :params, :current_user

    def assign_attributes
      product.assign_attributes(params)
    end

    def generate_slug
      product.name.parameterize
    end

    def valid_discount_price?
        return true if product.discount_price.blank?

        if product.discount_price >= product.price
            product.errors.add(
            :discount_price,
            "must be less than price"
            )

            return false
        end
        true
    end

    def attach_images
      return unless params[:images].present?

      product.images.attach(params[:images])
    end

  end
end