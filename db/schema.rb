# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2025_10_24_232313) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "conversations", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "initiator_id", null: false
    t.bigint "listing_id", null: false
    t.bigint "recipient_id", null: false
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["initiator_id"], name: "index_conversations_on_initiator_id"
    t.index ["listing_id", "initiator_id", "recipient_id"], name: "index_conversations_on_listing_and_participants", unique: true
    t.index ["listing_id"], name: "index_conversations_on_listing_id"
    t.index ["recipient_id"], name: "index_conversations_on_recipient_id"
  end

  create_table "deals", force: :cascade do |t|
    t.bigint "buyer_id", null: false
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.bigint "listing_id", null: false
    t.bigint "seller_id", null: false
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["buyer_id"], name: "index_deals_on_buyer_id"
    t.index ["listing_id"], name: "index_deals_on_listing_id"
    t.index ["seller_id"], name: "index_deals_on_seller_id"
  end

  create_table "listings", force: :cascade do |t|
    t.string "category", null: false
    t.string "condition", null: false
    t.datetime "created_at", null: false
    t.text "description", null: false
    t.integer "listing_type", default: 0, null: false
    t.string "location", null: false
    t.integer "status", default: 0, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["category"], name: "index_listings_on_category"
    t.index ["listing_type"], name: "index_listings_on_listing_type"
    t.index ["status"], name: "index_listings_on_status"
    t.index ["user_id"], name: "index_listings_on_user_id"
  end

  create_table "messages", force: :cascade do |t|
    t.text "body", null: false
    t.bigint "conversation_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["conversation_id"], name: "index_messages_on_conversation_id"
    t.index ["created_at"], name: "index_messages_on_created_at"
    t.index ["user_id"], name: "index_messages_on_user_id"
  end

  create_table "ratings", force: :cascade do |t|
    t.text "comment"
    t.datetime "created_at", null: false
    t.bigint "deal_id", null: false
    t.bigint "ratee_id", null: false
    t.bigint "rater_id", null: false
    t.integer "score"
    t.datetime "submitted_at"
    t.datetime "updated_at", null: false
    t.index ["deal_id", "rater_id"], name: "index_ratings_on_deal_id_and_rater_id", unique: true
    t.index ["deal_id"], name: "index_ratings_on_deal_id"
    t.index ["ratee_id"], name: "index_ratings_on_ratee_id"
    t.index ["rater_id"], name: "index_ratings_on_rater_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "avatar_url"
    t.text "bio"
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "password_digest", null: false
    t.datetime "updated_at", null: false
    t.string "username", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["username"], name: "index_users_on_username", unique: true
  end

  add_foreign_key "conversations", "listings"
  add_foreign_key "conversations", "users", column: "initiator_id"
  add_foreign_key "conversations", "users", column: "recipient_id"
  add_foreign_key "deals", "listings"
  add_foreign_key "deals", "users", column: "buyer_id"
  add_foreign_key "deals", "users", column: "seller_id"
  add_foreign_key "listings", "users"
  add_foreign_key "messages", "conversations"
  add_foreign_key "messages", "users"
  add_foreign_key "ratings", "deals"
  add_foreign_key "ratings", "users", column: "ratee_id"
  add_foreign_key "ratings", "users", column: "rater_id"
end
