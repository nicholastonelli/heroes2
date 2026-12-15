puts "Seeding Character: Ritza Willow..."

ritza = Character.create!(name: "Ritza Willow")
ritza.assign_attributes(
  level: 9,
  strength: 8,
  dexterity: 23,
  constitution: 14,
  intelligence: 16,
  wisdom: 8,
  charisma: 16,
  health: 76,
  bab: 8,
  fortitude: 8,
  reflex: 7,
  will: 2,
  gold: 1500000.0
)
ritza.user_id ||= User.first&.id
ritza.save!

# 1. Ensure ritza has a CharacterSlot for every SlotType
SlotType.find_each do |slot_type|
  CharacterSlot.find_or_create_by!(character: ritza, slot_type: slot_type)
end
