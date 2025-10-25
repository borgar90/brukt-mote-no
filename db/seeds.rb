# Seed data for brukt-mote.no demo

ActiveRecord::Base.transaction do
  puts "Creating demo users..."
  users = [
    { username: "emma", email: "emma@example.com", bio: "Vintage loving student based in Oslo", avatar_url: nil },
    { username: "lars", email: "lars@example.com", bio: "Dad clearing out the wardrobe", avatar_url: nil },
    { username: "sofia", email: "sofia@example.com", bio: "Designer who loves swapping clothes", avatar_url: nil }
  ].map do |attrs|
    user = User.find_or_initialize_by(email: attrs[:email])
    user.update!(attrs.merge(password: "password123", password_confirmation: "password123"))
    user
  end

  puts "Creating sample listings..."
  listings_data = [
    { user: users[0], title: "Vintage wool sweater", description: "Thick green wool sweater, slightly oversized and perfect for autumn.", category: "Sweater", condition: "Like new", listing_type: :sale, location: "Oslo" },
    { user: users[1], title: "Kids rain jacket size 6", description: "Waterproof jacket that has seen many adventures. Happy to trade for something similar.", category: "Kidswear", condition: "Good", listing_type: :trade, location: "Bergen" },
    { user: users[2], title: "Silk top", description: "Light blue silk top from a local designer. Free to a good home.", category: "Top", condition: "Like new", listing_type: :giveaway, location: "Trondheim" }
  ]

  listings = listings_data.map do |attrs|
    Listing.find_or_create_by!(title: attrs[:title], user: attrs[:user]) do |listing|
      listing.assign_attributes(attrs)
    end
  end

  puts "Creating sample conversations and messages..."
  conversation = Conversation.find_or_create_by!(listing: listings[0], initiator: users[1], recipient: users[0])
  conversation.messages.find_or_create_by!(user: users[1], body: "Hi! Is the sweater still available?")
  conversation.messages.find_or_create_by!(user: users[0], body: "Yes, it is. Can we meet at Majorstuen tomorrow?")

  puts "Seeding initial deal + ratings..."
  deal = Deal.find_or_create_by!(listing: listings[0]) do |new_deal|
    new_deal.seller = users[0]
    new_deal.buyer = users[1]
    new_deal.status = :completed
    new_deal.completed_at = Time.current - 2.days
  end

  if deal.completed?
    seller_rating = deal.ratings.find_or_create_by!(rater: users[0], ratee: users[1])
    buyer_rating = deal.ratings.find_or_create_by!(rater: users[1], ratee: users[0])

    seller_rating.update!(score: 5, comment: "Great trade!", submitted_at: Time.current - 1.day)
    buyer_rating.update!(score: 5, comment: "Sweater was just as described.", submitted_at: Time.current - 1.day)
  end
end
