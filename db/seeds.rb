# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


puts "Seeding SlotTypes..."

slot_types_data = [
  { name: "Head", category: "head" },
  { name: "Face", category: "face" },
  { name: "Throat", category: "throat" },
  { name: "Shoulders", category: "shoulders" },
  { name: "Body", category: "body" },
  { name: "Torso", category: "torso" },
  { name: "Arms", category: "arms" },
  { name: "Hands", category: "hands" },
  { name: "Left Ring", category: "ring" },
  { name: "Right Ring", category: "ring" },
  { name: "Waist", category: "waist" },
  { name: "Feet", category: "feet" },
  { name: "Primary Hand", category: "weapon" },
  { name: "Offhand", category: "weapon" },
  { name: "Side Weapon", category: "weapon" },
  { name: "Hidden Weapon", category: "weapon" },
  { name: "Long Weapon", category: "weapon" }
]

slot_types_data.each do |attrs|
  SlotType.find_or_create_by!(name: attrs[:name]) do |slot_type|
    slot_type.category = attrs[:category]
  end
end

puts "Loading modular seed files..."

load Rails.root.join("db/seeds/items.rb")
load Rails.root.join("db/seeds/special_abilities.rb")
load Rails.root.join("db/seeds/characters.rb")
load Rails.root.join("db/seeds/phearon_items.rb")



puts "All seeds completed!"
