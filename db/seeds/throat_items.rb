throat_items = [
    # --- THROAT (Neck) ---
  {
    name: "Amulet of Natural Armor +1",
    slot_category: "throat",
    base_modifiers: [
      { "stat" => "armor_class", "type" => "natural_armor", "value" => 1 }
    ],
    description: "Toughens the wearer's body and flesh, giving a +1 natural armor bonus to Armor Class."
  },
  {
    name: "Amulet of Natural Armor +2",
    slot_category: "throat",
    base_modifiers: [
      { "stat" => "armor_class", "type" => "natural_armor", "value" => 2 }
    ],
    description: "Toughens the wearer's body and flesh, giving a +2 natural armor bonus to Armor Class."
  },
  {
    name: "Amulet of Health +2",
    slot_category: "throat",
    base_modifiers: [
      { "stat" => "constitution", "type" => "enhancement", "value" => 2 }
    ],
    description: "A golden disk bearing a lion motif that grants a +2 enhancement bonus to Constitution."
  },
  {
    name: "Periapt of Wisdom +2",
    slot_category: "throat",
    base_modifiers: [
      { "stat" => "wisdom", "type" => "enhancement", "value" => 2 }
    ],
    description: "This blue-jeweled pearl on a silver chain grants a +2 enhancement bonus to Wisdom."
  },
  {
    name: "Amulet of Mighty Fists +1",
    slot_category: "throat",
    base_modifiers: [
      { "stat" => "attack_roll", "type" => "enhancement", "value" => 1 },
      { "stat" => "damage_roll", "type" => "enhancement", "value" => 1 }
    ],
    description: "Grants a +1 enhancement bonus on attack and damage rolls with unarmed attacks and natural weapons."
  },
]

throat_items.each do |attrs|
item = Item.find_or_initialize_by(name: attrs[:name])
item.update!(
slot_category: attrs[:slot_category],
base_modifiers: attrs[:base_modifiers],
description: attrs[:description]
)
end