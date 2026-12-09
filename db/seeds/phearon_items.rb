# db/seeds/phearon_items.rb
puts "Seeding Phearon's extended multi-category arsenal & gear..."

phearon = Character.find_by!(name: "Phearon")

# Ensure extra 3.5e SRD items exist if not already in items.rb
belt_of_dwarvenkind = Item.find_or_create_by!(name: "Belt of Dwarvenkind") do |i|
  i.slot_category = "waist"
  i.base_modifiers = [
    { "stat" => "constitution", "type" => "enhancement", "value" => 2 },
    { "stat" => "specAbil", "type" => "item", "value" => "Darkvision 60 ft., +2 competence bonus on Charisma checks with dwarves." }
  ]
  i.description = "Grants +2 enhancement to Constitution, 60 ft. darkvision, and dwarven affinity."
end

hat_of_disguise = Item.find_or_create_by!(name: "Hat of Disguise") do |i|
  i.slot_category = "head"
  i.base_modifiers = [
    { "stat" => "specAbil", "type" => "item", "value" => "Allows wearer to alter appearance as with disguise self at will." }
  ]
  i.description = "Allows the wearer to use disguise self at will as a command word."
end

phearon_gear_list = [
  # --- HEAD (2 items) ---
  { item: Item.find_by!(name: "Headband of Intellect +2"), custom_name: nil, notes: "Boosts skill points and Search/Disable Device" },
  { item: hat_of_disguise, custom_name: "Feathered Rogue's Cap", notes: "Disguise self at will for infiltration" },

  # --- FACE (2 items) ---
  { item: Item.find_by!(name: "Goggles of Night"), custom_name: nil, notes: "Darkvision 60 ft. for scouting" },
  { item: Item.find_by!(name: "Eyes of the Eagle"), custom_name: nil, notes: "+5 competence bonus on Spot checks" },

  # --- THROAT (2 items) ---
  { item: Item.find_by!(name: "Amulet of Natural Armor +1"), custom_name: nil, notes: "+1 natural armor bonus to AC" },
  { item: Item.find_by!(name: "Amulet of Health +2"), custom_name: nil, notes: "+2 enhancement bonus to Constitution" },

  # --- SHOULDERS (2 items) ---
  { item: Item.find_by!(name: "Cloak of Resistance +2"), custom_name: nil, notes: "+2 resistance bonus to all saves" },
  { item: Item.find_by!(name: "Minor Cloak of Displacement"), custom_name: nil, notes: "20% miss chance in melee" },

  # --- BODY (2 items) ---
  { item: Item.find_by!(name: "Studded Leather Armor"), custom_name: "Shadow Studded Leather +1",
    custom_modifiers: [{ "stat" => "armor_class", "type" => "armor_enhancement", "value" => 1 }],
    notes: "Backup stealth armor" },
  { item: Item.find_by!(name: "Chain Shirt"), custom_name: "Masterwork Chain Shirt", notes: "Standard patrol armor" },

  # --- TORSO (2 items) ---
  { item: Item.find_by!(name: "Vest of Escape"), custom_name: nil, notes: "+4 Open Lock, +6 Escape Artist" },
  { item: Item.find_by!(name: "Druid's Vestment"), custom_name: "Emerald Silk Vestment", notes: "Ceremonial woodland vestment" },

  # --- ARMS (2 items) ---
  { item: Item.find_by!(name: "Bracers of Armor +2"), custom_name: nil, notes: "+2 armor bonus when unarmored" },
  { item: Item.find_by!(name: "Bracers of Archery, Lesser"), custom_name: nil, notes: "+1 competence bonus on bow attacks" },
  # --- HANDS (2 items) ---
  { item: Item.find_by!(name: "Gloves of Dexterity +2"), custom_name: nil, notes: "+2 enhancement bonus to Dexterity" },
  { item: Item.find_by!(name: "Gloves of Swimming and Climbing"), custom_name: nil, notes: "+5 competence to Swim and Climb" },

  # --- RINGS (3 items) ---
  { item: Item.find_by!(name: "Ring of Protection +2"), custom_name: nil, notes: "+2 deflection bonus to AC" },
  { item: Item.find_by!(name: "Ring of Blinking"), custom_name: nil, notes: "Blink on command for sneak attacks" },
  { item: Item.find_by!(name: "Ring of Feather Falling"), custom_name: nil, notes: "Automatic feather fall safety ring" },

  # --- WAIST (2 items) ---
  { item: Item.find_by!(name: "Belt of Giant Strength +4"), custom_name: nil, notes: "+4 enhancement bonus to Strength" },
  { item: belt_of_dwarvenkind, custom_name: nil, notes: "+2 Constitution and darkvision" },

  # --- FEET (2 items) ---
  { item: Item.find_by!(name: "Boots of Speed"), custom_name: nil, notes: "Haste 10 rounds/day" },
  { item: Item.find_by!(name: "Boots of Striding and Springing"), custom_name: nil, notes: "+10 ft. speed and +5 Jump" },

  # --- WEAPONS & SHIELDS (4 additional items) ---
  { item: Item.find_by!(name: "Scimitar"), custom_name: "Flaming Scimitar +1",
    custom_modifiers: [
      { "stat" => "attack_roll", "type" => "enhancement", "value" => 1 },
      { "stat" => "damage_roll", "type" => "enhancement", "value" => 1 },
      { "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d6 slashing + 1d6 fire" }
    ],
    notes: "Enchanted curved blade" },
  { item: Item.find_by!(name: "Longsword"), custom_name: "Silvered Longsword +1",
    custom_modifiers: [
      { "stat" => "attack_roll", "type" => "enhancement", "value" => 1 },
      { "stat" => "damage_roll", "type" => "enhancement", "value" => 1 }
    ],
    notes: "Alchemical silver blade" },
  { item: Item.find_by!(name: "Longbow"), custom_name: "Composite Longbow +1",
    custom_modifiers: [
      { "stat" => "attack_roll", "type" => "enhancement", "value" => 1 },
      { "stat" => "damage_roll", "type" => "enhancement", "value" => 1 }
    ],
    notes: "Long-range sniping bow" },
  { item: Item.find_by!(name: "Light Steel Shield"), custom_name: "Light Steel Shield +1",
    custom_modifiers: [{ "stat" => "armor_class", "type" => "shield_enhancement", "value" => 1 }],
    notes: "Backup offhand shield (+2 total shield AC)" },

  # --- SLOTLESS & CONSUMABLES (3 items) ---
  { item: Item.find_by!(name: "Potion of Cure Moderate Wounds"), custom_name: nil, quantity: 4, notes: "Heals 2d8 + 3 HP" },
  { item: Item.find_by!(name: "Potion of Haste"), custom_name: nil, quantity: 2, notes: "5 rounds of haste" },
  { item: Item.find_by!(name: "Stone of Good Luck (Luckstone)"), custom_name: nil, quantity: 1, notes: "+1 luck bonus on saves and checks" }
]

phearon_gear_list.each do |entry|
  ci = phearon.character_items.find_or_initialize_by(
    item: entry[:item],
    custom_name: entry[:custom_name]
  )
  ci.quantity = entry[:quantity] || 1
  ci.custom_modifiers = entry[:custom_modifiers] || []
  ci.notes = entry[:notes]
  ci.save!
end

puts "Phearon total inventory count: #{phearon.character_items.count} items across all categories!"
