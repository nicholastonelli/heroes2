require 'pathname'

path = Pathname.new File.join Rails.root, 'db', 'seeds', 'templates'


Item.create!(
  name: "Example +2 Dex Ring",
  slot_category: "ring",
  base_modifiers: { "value" => "dexterity", "power" => 2 },
  description: "Adds +2 to Dexterity."
)

Item.create!(
  name: "Ring of Agile Defense",
  slot_category: "ring",
  base_modifiers: [
    { "stat" => "armor_class", "type" => "deflection", "value" => 2 },
    { "stat" => "dexterity", "type" => "enhancement", "value" => 4 }
  ],
  description: "Adds a +2 deflection bonus to Armor Class and a +4 enhancement bonus to Dexterity."
)

puts "Items: #{Item.count}"