puts "Seeding D&D 3.5e SRD Vehicles, Livestock & Trade Goods..."

SRD_ASSET_CATALOG = [
  # Livestock & Mounts
  { name: "Chicken", category: "Livestock & Mounts", unit_value: 0.02, notes: "2 cp (PHB Trade Goods)" },
  { name: "Goat", category: "Livestock & Mounts", unit_value: 1.0, notes: "1 gp" },
  { name: "Sheep", category: "Livestock & Mounts", unit_value: 2.0, notes: "2 gp" },
  { name: "Pig", category: "Livestock & Mounts", unit_value: 3.0, notes: "3 gp" },
  { name: "Donkey or Mule", category: "Livestock & Mounts", unit_value: 8.0, notes: "8 gp — Carries up to 230 lbs (light) / 690 lbs (heavy)" },
  { name: "Cow", category: "Livestock & Mounts", unit_value: 10.0, notes: "10 gp" },
  { name: "Ox", category: "Livestock & Mounts", unit_value: 15.0, notes: "15 gp — Draft animal" },
  { name: "Guard Dog", category: "Livestock & Mounts", unit_value: 25.0, notes: "25 gp" },
  { name: "Riding Dog", category: "Livestock & Mounts", unit_value: 150.0, notes: "150 gp — Suitable for Small riders" },
  { name: "Light Horse", category: "Livestock & Mounts", unit_value: 75.0, notes: "75 gp — Speed 60 ft." },
  { name: "Light Warhorse", category: "Livestock & Mounts", unit_value: 150.0, notes: "150 gp — Combat-trained, Speed 60 ft." },
  { name: "Heavy Horse", category: "Livestock & Mounts", unit_value: 200.0, notes: "200 gp — Speed 50 ft." },
  { name: "Heavy Warhorse", category: "Livestock & Mounts", unit_value: 400.0, notes: "400 gp — Combat-trained, Speed 50 ft." },

  # Vehicles & Wagons
  { name: "Cart", category: "Vehicles & Wagons", unit_value: 15.0, notes: "15 gp — Two-wheeled vehicle, holds up to 1/2 ton" },
  { name: "Wagon", category: "Vehicles & Wagons", unit_value: 35.0, notes: "35 gp — Four-wheeled open vehicle, holds up to 2 tons" },
  { name: "Sled", category: "Vehicles & Wagons", unit_value: 20.0, notes: "20 gp — Holds up to 1 ton on snow/ice" },
  { name: "Carriage", category: "Vehicles & Wagons", unit_value: 100.0, notes: "100 gp — Enclosed passenger transport" },
  { name: "Rowboat", category: "Vehicles & Wagons", unit_value: 50.0, notes: "50 gp — Holds 2–3 Medium passengers" },
  { name: "Keelboat", category: "Vehicles & Wagons", unit_value: 3000.0, notes: "3,000 gp — 50–75 ft. river/coastal vessel" },
  { name: "Longship", category: "Vehicles & Wagons", unit_value: 10000.0, notes: "10,000 gp — 75 ft. oared and sailed vessel" },
  { name: "Sailing Ship", category: "Vehicles & Wagons", unit_value: 10000.0, notes: "10,000 gp — Seagoing merchant vessel" },

  # Trade Goods
  { name: "Wheat (1 lb.)", category: "Trade Goods", unit_value: 0.01, notes: "1 cp per pound" },
  { name: "Flour (1 lb.)", category: "Trade Goods", unit_value: 0.02, notes: "2 cp per pound" },
  { name: "Iron (1 lb.)", category: "Trade Goods", unit_value: 0.10, notes: "1 sp per pound" },
  { name: "Canvas (1 sq. yd.)", category: "Trade Goods", unit_value: 0.10, notes: "1 sp per square yard" },
  { name: "Copper (1 lb.)", category: "Trade Goods", unit_value: 0.50, notes: "5 sp per pound" },
  { name: "Cotton Cloth (1 sq. yd.)", category: "Trade Goods", unit_value: 0.50, notes: "5 sp per square yard" },
  { name: "Ginger (1 lb.)", category: "Trade Goods", unit_value: 2.0, notes: "2 gp per pound" },
  { name: "Pepper (1 lb.)", category: "Trade Goods", unit_value: 2.0, notes: "2 gp per pound" },
  { name: "Linen (1 sq. yd.)", category: "Trade Goods", unit_value: 4.0, notes: "4 gp per square yard" },
  { name: "Salt (1 lb.)", category: "Trade Goods", unit_value: 5.0, notes: "5 gp per pound" },
  { name: "Silver (1 lb.)", category: "Trade Goods", unit_value: 5.0, notes: "5 gp per pound" },
  { name: "Silk (1 sq. yd.)", category: "Trade Goods", unit_value: 10.0, notes: "10 gp per square yard" },
  { name: "Cinnamon (1 lb.)", category: "Trade Goods", unit_value: 2.0, notes: "2 gp per pound" },
  { name: "Cloves (1 lb.)", category: "Trade Goods", unit_value: 15.0, notes: "15 gp per pound" },
  { name: "Saffron (1 lb.)", category: "Trade Goods", unit_value: 15.0, notes: "15 gp per pound" },
  { name: "Gold (1 lb.)", category: "Trade Goods", unit_value: 50.0, notes: "50 gp per pound" }
].freeze

if (phearon = Character.find_by(name: "Phearon"))
  phearon.character_assets.find_or_create_by!(name: "Wagon") do |a|
    a.category = "Vehicles & Wagons"
    a.quantity = 1
    a.unit_value = 35.0
    a.notes = "Party supply wagon parked outside town"
  end

  phearon.character_assets.find_or_create_by!(name: "Light Horse") do |a|
    a.category = "Livestock & Mounts"
    a.quantity = 2
    a.unit_value = 75.0
    a.notes = "Draft team pulling the party wagon"
  end

  phearon.character_assets.find_or_create_by!(name: "Salt (1 lb.)") do |a|
    a.category = "Trade Goods"
    a.quantity = 10
    a.unit_value = 5.0
    a.notes = "10 lb. cask of trade salt"
  end
end

puts "SRD Asset Catalog ready (#{SRD_ASSET_CATALOG.size} presets)!"
