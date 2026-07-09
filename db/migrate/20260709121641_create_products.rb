class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.references :category, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description
      t.decimal :price, precision: 10, scale: 2, null: false
      t.decimal :discount_price, precision: 10, scale: 2
      t.integer :stock, default: 0
      t.decimal :quantity, precision: 10, scale: 2
      t.string :unit, default: "kg"
      t.string :image_url
      t.string :city
      t.decimal :latitude, precision: 10, scale: 6
      t.decimal :longitude, precision: 10, scale: 6
      t.boolean :is_available, default: true
      t.boolean :is_featured, default: false
      t.boolean :is_organic, default: false
      t.string :sku

      t.timestamps
    end

    add_index :products, :slug, unique: true

    add_index :products, :name

    add_index :products, :city

    add_index :products, :price

    add_index :products, :is_available

    add_index :products, :is_featured

    add_index :products, :is_organic
  end
end
