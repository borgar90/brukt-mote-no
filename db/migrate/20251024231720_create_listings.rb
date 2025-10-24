class CreateListings < ActiveRecord::Migration[8.1]
  def change
    create_table :listings do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title, null: false
      t.text :description, null: false
      t.string :category, null: false
      t.string :condition, null: false
      t.integer :listing_type, null: false, default: 0
      t.integer :status, null: false, default: 0
      t.string :location, null: false

      t.timestamps
    end

    add_index :listings, :listing_type
    add_index :listings, :status
    add_index :listings, :category
  end
end
