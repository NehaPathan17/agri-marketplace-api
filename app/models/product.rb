class Product < ApplicationRecord
  belongs_to :category
  belongs_to :user
  has_many_attached :images
  validate :validate_images

  validates :name,
            presence: true, 
            uniqueness: true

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

  private

  ALLOWED_TYPES = %w[
    image/jpeg
    image/jpg
    image/png
    image/webp
  ].freeze

  MAX_IMAGE_SIZE = 5.megabytes

  MAX_IMAGES = 5

  def validate_images

    return unless images.attached?

    if images.count > MAX_IMAGES

      errors.add(
        :images,
        "maximum #{MAX_IMAGES} images allowed"
      )

    end

    images.each do |image|

      unless ALLOWED_TYPES.include?(image.content_type)

        errors.add(
          :images,
          "#{image.filename} has invalid format"
        )

      end

      if image.byte_size > MAX_IMAGE_SIZE

        errors.add(
          :images,
          "#{image.filename} exceeds 5 MB"
        )

      end

    end

  end

end
