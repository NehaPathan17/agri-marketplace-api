module Categories
  class CategoryService
    attr_reader :params

    def initialize(params)
      @params = params
    end

    def create
      category = Category.new(params)

      generate_slug(category)

      category.save

      category
    end

    def update(category)
      category.assign_attributes(params)

      generate_slug(category)

      category.save

      category
    end

    private

    def generate_slug(category)
      slug = category.name.parameterize
      original_slug = slug
      counter = 1

      while Category.where.not(id: category.id).exists?(slug: slug)
        slug = "#{original_slug}-#{counter}"
        counter += 1
      end

      category.slug = slug
    end
  end
end