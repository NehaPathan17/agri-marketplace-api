class ProductSerializer < ActiveModel::Serializer
  attributes :id
             :name,
             :slug,
             :description,
             :price,
             :discount_price,
             :stock,
             :quantity,
             :unit,
             :image_url,
             :city,
             :latitude,
             :longitude,
             :is_available,
             :is_featured,
             :is_organic

  belongs_to :category
  belongs_to :user
end
