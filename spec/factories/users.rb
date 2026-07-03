FactoryBot.define do
  factory :user do
    name { "MyString" }
    phone { "MyString" }
    role { 1 }
    city { "MyString" }
    latitude { "9.99" }
    longitude { "9.99" }
    is_active { false }
  end
end
