class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :name
      t.string :phone
      t.integer :role
      t.string :city
      t.decimal :latitude
      t.decimal :longitude
      t.boolean :is_active

      t.timestamps
    end

    add_index :users, :phone, unique: true
  end
end
