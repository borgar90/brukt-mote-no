# Seed data for brukt-mote.no demo

ActiveRecord::Base.transaction do
  puts "Creating demo users..."
  users = [
    { username: "emma", email: "emma@example.com", bio: "Vintage-elskende student fra Oslo", avatar_url: nil },
    { username: "lars", email: "lars@example.com", bio: "Pappa med garderobeopprydding", avatar_url: nil },
    { username: "sofia", email: "sofia@example.com", bio: "Designer som elsker bytteøkonomi", avatar_url: nil }
  ].map do |attrs|
    user = User.find_or_initialize_by(email: attrs[:email])
    user.update!(attrs.merge(password: "password123", password_confirmation: "password123"))
    user
  end

  puts "Creating sample listings..."
  listings_data = [
    { user: users[0], title: "Vintage ullgenser", description: "Deilig tykk ullgenser i grønn melering. Litt oversize og perfekt for høsten.", category: "Genser", condition: "Som nytt", listing_type: :sale, location: "Oslo" },
    { user: users[1], title: "Barnejakke str 6", description: "Vanntett jakke som har vært med på mange eventyr. Byttes gjerne mot noe similar.", category: "Barneklær", condition: "God", listing_type: :trade, location: "Bergen" },
    { user: users[2], title: "Silketopp", description: "Lys blå silketopp fra lokal designer. Gies bort til rett person.", category: "Topp", condition: "Som nytt", listing_type: :giveaway, location: "Trondheim" }
  ]

  listings = listings_data.map do |attrs|
    Listing.find_or_create_by!(title: attrs[:title], user: attrs[:user]) do |listing|
      listing.assign_attributes(attrs)
    end
  end

  puts "Creating sample conversations and messages..."
  conversation = Conversation.find_or_create_by!(listing: listings[0], initiator: users[1], recipient: users[0])
  conversation.messages.find_or_create_by!(user: users[1], body: "Hei! Er genseren fortsatt tilgjengelig?")
  conversation.messages.find_or_create_by!(user: users[0], body: "Ja, den er ledig. Kan møtes på Majorstuen i morgen.")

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

    seller_rating.update!(score: 5, comment: "Kjempehyggelig handel!", submitted_at: Time.current - 1.day)
    buyer_rating.update!(score: 5, comment: "Genseren var akkurat som beskrevet.", submitted_at: Time.current - 1.day)
  end
end
