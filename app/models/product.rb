class Product < ApplicationRecord
  belongs_to :category
  belongs_to :user

  validates :name,
            presence: true

  validates :slug,
            presence: true,
            uniqueness: true

  validates :price,
            presence: true,
            numericality: {
              greater_than: 0
            }

  validates :stock,
            numericality: {
              greater_than_or_equal_to: 0
            }

  validates :quantity,
            numericality: {
              greater_than: 0
            }

  validates :unit,
            presence: true

  scope :available,
      -> { where(is_available: true) }

  scope :featured,
        -> { where(is_featured: true) }

  scope :organic,
        -> { where(is_organic: true) }

  scope :latest,
        -> { order(created_at: :desc) }

  scope :price_low_to_high,
        -> { order(price: :asc) }

  scope :price_high_to_low,
        -> { order(price: :desc) }

end
