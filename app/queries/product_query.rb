class ProductQuery

  def initialize(params)

    @params = params

    @products = Product.includes(
      :category,
      :user
    )

  end

  def call

    search

    category

    city

    organic

    available

    sort

    price

    @products

  end

  private

  attr_reader :params

  def search

    return unless params[:search].present?

    @products =
      @products.where(
        "LOWER(name) LIKE ?",
        "%#{params[:search].downcase}%"
      )

  end

  def category

    return unless params[:category_id].present?

    @products =
      @products.where(
        category_id: params[:category_id]
      )

  end

  def city

    return unless params[:city].present?

    @products =
      @products.where(
        city: params[:city]
      )

  end

  def organic

    return unless params[:organic].present?

    @products =
      @products.where(
        is_organic: ActiveModel::Type::Boolean.new.cast(params[:organic])
      )

  end

  def available

    return unless params[:available].present?

    @products =
      @products.where(
        is_available: ActiveModel::Type::Boolean.new.cast(params[:available])
      )

  end

  def sort

    case params[:sort]

    when "latest"

      @products =
        @products.order(
          created_at: :desc
        )

    when "price_low"

      @products =
        @products.order(
          price: :asc
        )

    when "price_high"

      @products =
        @products.order(
          price: :desc
        )

    when "name"

      @products =
        @products.order(
          name: :asc
        )

    else

      @products =
        @products.order(
          created_at: :desc
        )

    end



  end

  def price
    return unless params[:min_price].present? || params[:max_price].present?

    if params[:min_price].present?
        @products = @products.where("price >= ?", params[:min_price])
    end

    if params[:max_price].present?
        @products = @products.where("price <= ?", params[:max_price])
    end
  end

end