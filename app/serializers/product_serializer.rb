class ProductSerializer < ActiveModel::Serializer
  include Rails.application.routes.url_helpers
  attributes :id,
             :name,
             :slug,
             :description,
             :price,
             :discount_price,
             :stock,
             :quantity,
             :unit,
             :images,
             :city,
             :latitude,
             :longitude,
             :is_available,
             :is_featured,
             :is_organic

  belongs_to :category
  belongs_to :user

  def images
    return [] unless object.images.attached?

    object.images.map do |image|
      {
        id: image.id,
        filename: image.filename.to_s,
        content_type: image.content_type,
        byte_size: image.byte_size,
        url: rails_blob_url(image)
      }
    end
  end
  
end
