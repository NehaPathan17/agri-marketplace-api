# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


User.destroy_all

User.create!(
  name: "Admin",
  phone: "9999999999",
  role: :admin,
  is_active: true,
  city: "Nagpur"
)

User.create!(
  name: "Neha",
  phone: "8888888888",
  role: :customer,
  is_active: true,
  city: "Nagpur"
)

admin = User.find_or_create_by!(phone: "9999999999") do |user|
  user.name = "Admin"
  user.role = :admin
  user.city = "Nagpur"
end

category = Category.find_or_create_by!(name: "Vegetables") do |cat|
  cat.description = "Fresh Vegetables"
  cat.is_active = true
end

Product.find_or_create_by!(slug: "fresh-tomato") do |product|
  product.name = "Fresh Tomato"
  product.description = "Fresh Organic Tomato"
  product.category = category
  product.user = admin
  product.price = 40
  product.discount_price = 35
  product.stock = 100
  product.quantity = 1
  product.unit = "kg"
  product.image_url = "https://example.com/tomato.jpg"
  product.city = "Nagpur"
  product.latitude = 21.1458
  product.longitude = 79.0882
  product.is_available = true
  product.is_featured = true
  product.is_organic = true
end

