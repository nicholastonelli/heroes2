body_items = [
     # --- BODY (Armor & Robes) ---
  {
    name: "Leather Armor",
    slot_category: "body",
    base_modifiers: [
      { "stat" => "armor_class", "type" => "armor", "value" => 2 },
      { "stat" => "maxDex", "type" => "armor", "value" => 6 },
      { "stat" => "armorCheckPenalty", "type" => "armor", "value" => 0 }
    ],
    description: "Light armor (+2 armor bonus, Max Dex +6, Armor Check Penalty 0)."
  },
  {
    name: "Studded Leather Armor",
    slot_category: "body",
    base_modifiers: [
      { "stat" => "armor_class", "type" => "armor", "value" => 3 },
      { "stat" => "maxDex", "type" => "armor", "value" => 5 },
      { "stat" => "armorCheckPenalty", "type" => "armor", "value" => -1 }
    ],
    description: "Light armor (+3 armor bonus, Max Dex +5, Armor Check Penalty -1)."
  },
  {
    name: "Chain Shirt",
    slot_category: "body",
    base_modifiers: [
      { "stat" => "armor_class", "type" => "armor", "value" => 4 },
      { "stat" => "maxDex", "type" => "armor", "value" => 4 },
      { "stat" => "armorCheckPenalty", "type" => "armor", "value" => -2 }
    ],
    description: "Light armor (+4 armor bonus, Max Dex +4, Armor Check Penalty -2)."
  },
  {
    name: "Mithral Shirt",
    slot_category: "body",
    base_modifiers: [
      { "stat" => "armor_class", "type" => "armor", "value" => 4 },
      { "stat" => "maxDex", "type" => "armor", "value" => 6 },
      { "stat" => "armorCheckPenalty", "type" => "armor", "value" => 0 }
    ],
    description: "Fine mithral chain shirt (+4 armor bonus, Max Dex +6, Armor Check Penalty 0)."
  },
  {
    name: "Breastplate",
    slot_category: "body",
    base_modifiers: [
      { "stat" => "armor_class", "type" => "armor", "value" => 5 },
      { "stat" => "maxDex", "type" => "armor", "value" => 3 },
      { "stat" => "armorCheckPenalty", "type" => "armor", "value" => -4 }
    ],
    description: "Medium armor (+5 armor bonus, Max Dex +3, Armor Check Penalty -4)."
  },
  {
    name: "Full Plate",
    slot_category: "body",
    base_modifiers: [
      { "stat" => "armor_class", "type" => "armor", "value" => 8 },
      { "stat" => "maxDex", "type" => "armor", "value" => 1 },
      { "stat" => "armorCheckPenalty", "type" => "armor", "value" => -6 }
    ],
    description: "Heavy armor (+8 armor bonus, Max Dex +1, Armor Check Penalty -6)."
  },

]

body_items.each do |attrs|
item = Item.find_or_initialize_by(name: attrs[:name])
item.update!(
slot_category: attrs[:slot_category],
base_modifiers: attrs[:base_modifiers],
description: attrs[:description]
)
end