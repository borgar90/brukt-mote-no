class CreateConversations < ActiveRecord::Migration[8.1]
  def change
    create_table :conversations do |t|
      t.references :listing, null: false, foreign_key: true
      t.references :initiator, null: false, foreign_key: { to_table: :users }
      t.references :recipient, null: false, foreign_key: { to_table: :users }
      t.integer :status, null: false, default: 0

      t.timestamps
    end

    add_index :conversations, [:listing_id, :initiator_id, :recipient_id], unique: true, name: "index_conversations_on_listing_and_participants"
  end
end
