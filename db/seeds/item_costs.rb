# db/seeds/item_costs.rb
puts "Seeding D&D 3.5e SRD Item Costs (in gp)..."

srd_costs = {
  # --- HEAD ---
  "Headband of Intellect +2" => 4000,
  "Headband of Intellect +4" => 16000,
  "Circlet of Persuasion" => 4500,
  "Helm of Telepathy" => 27000,
  "Hat of Disguise" => 1800,

  # --- FACE ---
  "Goggles of Night" => 12000,
  "Eyes of the Eagle" => 2500,
  "Lens of Detection" => 3500,

  # --- THROAT ---
  "Amulet of Natural Armor +1" => 2000,
  "Amulet of Natural Armor +2" => 8000,
  "Amulet of Health +2" => 4000,
  "Periapt of Wisdom +2" => 4000,
  "Amulet of Mighty Fists +1" => 6000,

  # --- SHOULDERS ---
  "Cloak of Resistance +1" => 1000,
  "Cloak of Resistance +2" => 4000,
  "Cloak of Charisma +2" => 4000,
  "Cloak of Elvenkind" => 2500,
  "Minor Cloak of Displacement" => 24000,

  # --- BODY (Armor) ---
  "Leather Armor" => 10,
  "Studded Leather Armor" => 25,
  "Chain Shirt" => 100,
  "Mithral Shirt" => 1100,
  "Breastplate" => 200,
  "Full Plate" => 1500,

  # --- TORSO ---
  "Vest of Escape" => 5200,
  "Druid's Vestment" => 3750,

  # --- ARMS ---
  "Bracers of Armor +1" => 1000,
  "Bracers of Armor +2" => 4000,
  "Bracers of Armor +4" => 16000,
  "Bracers of Archery, Lesser" => 5000,

  # --- HANDS ---
  "Gloves of Dexterity +2" => 4000,
  "Gloves of Dexterity +4" => 16000,
  "Gauntlets of Ogre Power" => 4000,
  "Gloves of Swimming and Climbing" => 6250,

  # --- RINGS ---
  "Ring of Protection +1" => 2000,
  "Ring of Protection +2" => 8000,
  "Ring of Protection +3" => 18000,
  "Ring of Blinking" => 27000,
  "Ring of Telekinesis" => 75000,
  "Ring of Feather Falling" => 2200,
  "Ring of Freedom of Movement" => 40000,
  "Ring of Force Shield" => 8500,

    # --- WAIST ---
  "Belt of Giant Strength +4" => 16000,
  "Belt of Giant Strength +6" => 36000,
  "Belt of Dwarvenkind" => 14900,
  "Monk's Belt" => 13000,

  # --- FEET ---
  "Boots of Speed" => 12000,
  "Boots of Elvenkind" => 2500,
  "Boots of Striding and Springing" => 5500,
  "Slippers of Spider Climbing" => 4800,

  # --- SHIELDS ---
  "Buckler" => 15,
  "Light Steel Shield" => 9,
  "Heavy Steel Shield" => 20,
  "Tower Shield" => 30,

  # --- WEAPONS ---
  "Unarmed Strike" => 0,
  "Club" => 0,
  "Dagger" => 2,
  "Dagger, punching" => 2,
  "Shortsword" => 10,
  "Rapier" => 20,
  "Scimitar" => 15,
  "Longsword" => 15,
  "Guisarme" => 9,
  "Greatsword" => 50,
  "Shortbow" => 30,
  "Longbow" => 75,
  "Aspergillum, Heavy" => 15,
  "Battle Gauntlet" => 15,
  "Fauchard" => 14,

  # --- SLOTLESS & CONSUMABLES ---
  "Potion of Cure Light Wounds" => 50,
  "Potion of Cure Moderate Wounds" => 300,
  "Potion of Haste" => 750,
  "Handy Haversack" => 2000,
  "Stone of Good Luck (Luckstone)" => 20000
}

updated_count = 0
srd_costs.each do |item_name, gp_cost|
  item = Item.find_by(name: item_name)
  if item
    item.update!(cost: gp_cost)
    updated_count += 1
  end
end

puts "Updated costs for #{updated_count} items!"
