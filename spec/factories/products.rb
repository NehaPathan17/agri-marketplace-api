FactoryBot.define do
  factory :product do
    category { nil }
    user { nil }
    name { "MyString" }
    slug { "MyString" }
    description { "MyText" }
    price { "9.99" }
    discount_price { "9.99" }
    stock { 1 }
    quantity { "9.99" }
    unit { "MyString" }
    image_url { "MyString" }
    city { "MyString" }
    latitude { "9.99" }
    longitude { "9.99" }
    is_available { false }
    is_featured { false }
    is_organic { false }
  end
end
