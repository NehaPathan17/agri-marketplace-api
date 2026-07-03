class UserSerializer < ActiveModel::Serializer

  attributes \
    :id,
    :name,
    :phone,
    :role,
    :city

end