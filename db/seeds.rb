# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require 'open-uri'

puts "Cleaning database..."
Review.destroy_all
Booking.destroy_all
Item.destroy_all
User.destroy_all

puts "Creating users..."
users = []

5.times do |i|
  user = User.create!(
    email: "user#{i+1}@example.com",
    password: "password",
    name: ["John Smith", "Sarah Johnson", "Mike Chen", "Emma Wilson", "David Brown"][i]
  )
  users << user
  puts "Created #{user.name}"
end

puts "Creating items..."

items_data = [
  {
    title: "Canon EOS R5",
    description: "Professional full-frame mirrorless camera with 45MP sensor. Perfect for both stills and 8K video. Includes battery grip and extra batteries.",
    price_per_day: 1200,
    category: "Camera",
    location: "Sea Point, Cape Town"
  },
  {
    title: "DJI Mavic 3 Pro",
    description: "Latest flagship drone with triple camera system. 43-min flight time, Hasselblad camera, and advanced obstacle avoidance.",
    price_per_day: 800,
    category: "Drone",
    location: "Camps Bay, Cape Town"
  },
  {
    title: "Sony A7IV Camera Body",
    description: "Versatile hybrid mirrorless camera. 33MP, 10fps burst, great low light performance. Perfect for weddings and events.",
    price_per_day: 950,
    category: "Camera",
    location: "Woodstock, Cape Town"
  },
  {
    title: "Rode Wireless GO II",
    description: "Dual channel wireless microphone system. Perfect for interviews, vlogs, and content creation. Includes 2 transmitters.",
    price_per_day: 350,
    category: "Audio",
    location: "Gardens, Cape Town"
  },
  {
    title: "Aputure 300D II",
    description: "Powerful 300W LED light with Bowens mount. Perfect for professional video production. Includes softbox and barn doors.",
    price_per_day: 600,
    category: "Lighting",
    location: "Observatory, Cape Town"
  },
  {
    title: "DJI Ronin RS3",
    description: "Professional 3-axis gimbal stabilizer. Supports cameras up to 4.5kg. Automated axis locks and 12-hour battery life.",
    price_per_day: 450,
    category: "Other",
    location: "Claremont, Cape Town"
  },
  {
    title: "Zoom H6 Audio Recorder",
    description: "6-track portable recorder with interchangeable mic capsules. Perfect for podcasts, interviews, and field recording.",
    price_per_day: 280,
    category: "Audio",
    location: "Rondebosch, Cape Town"
  },
  {
    title: "Godox AD600 Pro",
    description: "Portable 600W strobe flash with TTL. Built-in receiver, fast recycling, and 360 full-power flashes per charge.",
    price_per_day: 550,
    category: "Lighting",
    location: "Newlands, Cape Town"
  },
  {
    title: "Blackmagic Pocket 6K",
    description: "Cinema camera with Super 35 sensor. Records in Blackmagic RAW. Includes cage, follow focus, and batteries.",
    price_per_day: 1100,
    category: "Camera",
    location: "Salt River, Cape Town"
  },
  {
    title: "DJI Air 3",
    description: "Compact dual-camera drone with 46-min flight time. Great for travel and landscape photography.",
    price_per_day: 650,
    category: "Drone",
    location: "Muizenberg, Cape Town"
  }
]

items = []

items_data.each_with_index do |data, index|
  item = Item.create!(
    title: data[:title],
    description: data[:description],
    price_per_day: data[:price_per_day],
    category: data[:category],
    location: data[:location],
    user: users.sample
  )

  items << item
  puts "Created #{item.title}"
end

puts "Creating bookings..."

10.times do
  start_date = Date.today + rand(1..30).days
  end_date = start_date + rand(1..7).days

  booking = Booking.create!(
    user: users.sample,
    item: items.sample,
    start_date: start_date,
    end_date: end_date
  )

  puts "Created booking for #{booking.item.title}"
end

puts "Creating reviews..."

# Create some past bookings and reviews
5.times do
  user = users.sample
  item = items.sample

  start_date = Date.today - rand(10..60).days
  end_date = start_date + rand(2..5).days

  booking = Booking.create!(
    user: user,
    item: item,
    start_date: start_date,
    end_date: end_date
  )

  review = Review.create!(
    user: user,
    item: item,
    rating: rand(3..5),
    comment: [
      "Great equipment! Worked perfectly for my project.",
      "Owner was very helpful and the gear was in excellent condition.",
      "Exactly as described. Would definitely rent again!",
      "Professional quality equipment at a fair price.",
      "Smooth rental process and the gear exceeded my expectations."
    ].sample
  )

  puts "Created review for #{item.title}"
end

puts "Seed complete!"
puts "Created:"
puts "  - #{User.count} users"
puts "  - #{Item.count} items"
puts "  - #{Booking.count} bookings"
puts "  - #{Review.count} reviews"
puts ""
puts "Login with: user1@example.com / password"
