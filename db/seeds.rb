# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "Seeding Hotels..."

hotels_data = [
    {
        name: "Grand Plaza Hotel",
        address: "Downtown, City Center",
        price_per_night: 450,
        currency: "PLN",
        rating: 4.8,
        image_url: "https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&q=80&w=800",
        amenities: ["Spa", "Pool", "WiFi", "Restaurant"]
    },
    {
        name: "Cozy Corner Inn",
        address: "Historic District, Old Town",
        price_per_night: 280,
        currency: "PLN",
        rating: 4.2,
        image_url: "https://images.unsplash.com/photo-1582719508461-905c673771fd?auto=format&fit=crop&q=80&w=800",
        amenities: ["WiFi", "Breakfast", "Parking"]
    },
    {
        name: "Seaview Resort",
        address: "Beachfront Avenue",
        price_per_night: 800,
        currency: "PLN",
        rating: 4.9,
        image_url: "https://images.unsplash.com/photo-1571896349842-6e5c48dc52e3?auto=format&fit=crop&q=80&w=800",
        amenities: ["Beach Access", "Pool", "Bar", "Gym"]
    },
    {
        name: "Budget Stay Hostel",
        address: "Near Train Station",
        price_per_night: 120,
        currency: "PLN",
        rating: 3.5,
        image_url: "https://images.unsplash.com/photo-1555854743-e3c2f6a581ad?auto=format&fit=crop&q=80&w=800",
        amenities: ["WiFi", "Shared Kitchen", "Lockers"]
    },
    {
        name: "Business Executive Suites",
        address: "Financial District",
        price_per_night: 550,
        currency: "PLN",
        rating: 4.6,
        image_url: "https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&q=80&w=800",
        amenities: ["Business Center", "Gym", "Concierge"]
    }
]

hotels_data.each do |hotel_attrs|
  Hotel.find_or_create_by!(name: hotel_attrs[:name]) do |h|
    h.update!(hotel_attrs)
  end
end

puts "Seeding done."
