FactoryBot.define do
  factory :category do
    name { "MyString" }
    slug { "MyString" }
    description { "MyText" }
    image_url { "MyString" }
    display_order { 1 }
    is_active { false }
  end
end
