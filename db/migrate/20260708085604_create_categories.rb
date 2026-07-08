class CreateCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :categories do |t|
      t.string :name
      t.string :slug
      t.text :description
      t.string :image_url
      t.integer :display_order
      t.boolean :is_active

      t.timestamps
    end
    
    add_index :categories, :slug, unique: true
    add_index :categories, :name
    add_index :categories, :is_active
    
  end
end
