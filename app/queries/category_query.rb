class CategoryQuery
  attr_reader :params

  def initialize(params)
    @params = params
  end

  def call
    categories = Category.active.ordered

    categories = search(categories)
    categories = sort(categories)

    categories
  end

  private

  def search(categories)
    return categories unless params[:search].present?

    categories.where(
      "LOWER(name) LIKE ?",
      "%#{params[:search].downcase}%"
    )
  end

  def sort(categories)
    case params[:sort]

    when "name"
      categories.order(name: :asc)

    when "latest"
      categories.order(created_at: :desc)

    when "display_order"
      categories.order(display_order: :asc)

    else
      categories.order(display_order: :asc)
    end
  end
end