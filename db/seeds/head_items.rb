head_items = [
    # --- HEAD ---
  {
    name: "Headband of Intellect +2",
    slot_category: "head",
    base_modifiers: [
      { "stat" => "intelligence", "type" => "enhancement", "value" => 2 }
    ],
    description: "This intricate gold headband grants the wearer a +2 enhancement bonus to Intelligence."
  },
  {
    name: "Headband of Intellect +4",
    slot_category: "head",
    base_modifiers: [
      { "stat" => "intelligence", "type" => "enhancement", "value" => 4 }
    ],
    description: "This intricate gold headband grants the wearer a +4 enhancement bonus to Intelligence."
  },
  {
    name: "Circlet of Persuasion",
    slot_category: "head",
    base_modifiers: [
      { "stat" => "charisma_checks", "type" => "competence", "value" => 3 }
    ],
    description: "This silver headband grants a +3 competence bonus on Charisma-based checks."
  },
  {
    name: "Helm of Telepathy",
    slot_category: "head",
    base_modifiers: [
      { "stat" => "specAbil", "type" => "item", "value" => "Detect thoughts at will; send telepathic messages and cast suggestion (DC 14) 1/day." }
    ],
    description: "Allows the wearer to use detect thoughts at will and send telepathic messages to contacted creatures."
  }
]

head_items.each do |attrs|
item = Item.find_or_initialize_by(name: attrs[:name])
item.update!(
slot_category: attrs[:slot_category],
base_modifiers: attrs[:base_modifiers],
description: attrs[:description]
)
end