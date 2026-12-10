torso_items = [

  # --- TORSO (Shirts & Vests) ---
  {
    name: "Vest of Escape",
    slot_category: "torso",
    base_modifiers: [
      { "stat" => "open_lock", "type" => "competence", "value" => 4 },
      { "stat" => "escape_artist", "type" => "competence", "value" => 6 }
    ],
    description: "Silk vest with hidden lockpicks; grants +4 competence to Open Lock and +6 competence to Escape Artist."
  },
  {
    name: "Druid's Vestment",
    slot_category: "torso",
    base_modifiers: [
      { "stat" => "specAbil", "type" => "item", "value" => "Use wild shape 1 additional time per day." }
    ],
    description: "Light garment worn over normal clothing that grants one extra daily use of wild shape."
  },


]

torso_items.each do |attrs|
item = Item.find_or_initialize_by(name: attrs[:name])
item.update!(
slot_category: attrs[:slot_category],
base_modifiers: attrs[:base_modifiers],
description: attrs[:description]
)
end