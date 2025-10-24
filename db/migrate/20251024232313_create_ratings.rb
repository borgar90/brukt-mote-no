class CreateRatings < ActiveRecord::Migration[8.1]
  def change
    create_table :ratings do |t|
      t.references :deal, null: false, foreign_key: true
      t.references :rater, null: false, foreign_key: { to_table: :users }
      t.references :ratee, null: false, foreign_key: { to_table: :users }
      t.integer :score
      t.text :comment
      t.datetime :submitted_at

      t.timestamps
    end

    add_index :ratings, [:deal_id, :rater_id], unique: true
  end
end
