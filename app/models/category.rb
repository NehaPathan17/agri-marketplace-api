class Category < ApplicationRecord

    has_many :products, dependent: :destroy
    
    validates :name,
                presence: true,
                uniqueness: true

    validates :slug,
                presence: true,
                uniqueness: true

    before_validation :generate_slug

    scope :active, -> { where(is_active: true) }
    scope :ordered, -> { order(:display_order) }
    scope :search, ->(query){ where( "LOWER(name) LIKE ?", "%#{query.downcase}%" ) }

    private

    def generate_slug
        self.slug = name.to_s.parameterize
    end
end
