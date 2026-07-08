class CategorySerializer < ActiveModel::Serializer

    attributes :id,
                :name,
                :slug,
                :description,
                :image_url,
                :display_order,
                :is_active
end