face_items = [

 # --- FACE (Eyes) ---
  {
    name: "Goggles of Night",
    slot_category: "face",
    base_modifiers: [
      { "stat" => "specAbil", "type" => "item", "value" => "Darkvision 60 ft." }
    ],
    description: "These dark crystal lenses grant the wearer darkvision out to 60 feet."
  },
  {
    name: "Eyes of the Eagle",
    slot_category: "face",
    base_modifiers: [
      { "stat" => "spot", "type" => "competence", "value" => 5 }
    ],
    description: "These crystal lenses fit over the user's eyes and grant a +5 competence bonus on Spot checks."
  },
  {
    name: "Lens of Detection",
    slot_category: "face",
    base_modifiers: [
      { "stat" => "search", "type" => "competence", "value" => 5 },
      { "stat" => "survival", "type" => "competence", "value" => 5 }
    ],
    description: "Grants a +5 competence bonus on Search checks and Survival checks when tracking."
  }

]

face_items.each do |attrs|
item = Item.find_or_initialize_by(name: attrs[:name])
item.update!(
slot_category: attrs[:slot_category],
base_modifiers: attrs[:base_modifiers],
description: attrs[:description]
)
end