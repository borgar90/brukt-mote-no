class CreateDeals < ActiveRecord::Migration[8.1]
  def change
    create_table :deals do |t|
      t.references :listing, null: false, foreign_key: true
      t.references :seller, null: false, foreign_key: { to_table: :users }
      t.references :buyer, null: false, foreign_key: { to_table: :users }
      t.integer :status, null: false, default: 0
      t.datetime :completed_at

      t.timestamps
    end

    add_index :deals, :listing_id, unique: true, if_not_exists: true
  end
end
