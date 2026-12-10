shoulder_items = [

# --- SHOULDERS ---
  {
    name: "Cloak of Resistance +1",
    slot_category: "shoulders",
    base_modifiers: [
      { "stat" => "fortitude", "type" => "resistance", "value" => 1 },
      { "stat" => "reflex", "type" => "resistance", "value" => 1 },
      { "stat" => "will", "type" => "resistance", "value" => 1 }
    ],
    description: "Offers magic protection in the form of a +1 resistance bonus on all saving throws."
  },
  {
    name: "Cloak of Resistance +2",
    slot_category: "shoulders",
    base_modifiers: [
      { "stat" => "fortitude", "type" => "resistance", "value" => 2 },
      { "stat" => "reflex", "type" => "resistance", "value" => 2 },
      { "stat" => "will", "type" => "resistance", "value" => 2 }
    ],
    description: "Offers magic protection in the form of a +2 resistance bonus on all saving throws."
  },
  {
    name: "Cloak of Charisma +2",
    slot_category: "shoulders",
    base_modifiers: [
      { "stat" => "charisma", "type" => "enhancement", "value" => 2 }
    ],
    description: "This lightweight cloak grants a +2 enhancement bonus to Charisma."
  },
  {
    name: "Cloak of Elvenkind",
    slot_category: "shoulders",
    base_modifiers: [
      { "stat" => "hide", "type" => "competence", "value" => 5 }
    ],
    description: "Plain gray cloak that grants a +5 competence bonus on Hide checks."
  },
  {
    name: "Minor Cloak of Displacement",
    slot_category: "shoulders",
    base_modifiers: [
      { "stat" => "specAbil", "type" => "item", "value" => "Continuous 20% miss chance due to displacement." }
    ],
    description: "Distorts the wearer's position, granting a continuous 20% miss chance against attacks."
  },
]

shoulder_items.each do |attrs|
item = Item.find_or_initialize_by(name: attrs[:name])
item.update!(
slot_category: attrs[:slot_category],
base_modifiers: attrs[:base_modifiers],
description: attrs[:description]
)
end