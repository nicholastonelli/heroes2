require 'pathname'

path = Pathname.new File.join Rails.root, 'db', 'seeds', 'templates'


# db/seeds/items.rb
puts "Seeding D&D 3.5e Open SRD Items..."

srd_items = [

  # --- HANDS (Gloves & Gauntlets) ---
  {
    name: "Gloves of Dexterity +2",
    slot_category: "hands",
    base_modifiers: [
      { "stat" => "dexterity", "type" => "enhancement", "value" => 2 }
    ],
    description: "Thin leather gloves that grant a +2 enhancement bonus to Dexterity."
  },
  {
    name: "Gloves of Dexterity +4",
    slot_category: "hands",
    base_modifiers: [
{ "stat" => "dexterity", "type" => "enhancement", "value" => 4 }
],
description: "Thin leather gloves that grant a +4 enhancement bonus to Dexterity."
},
{
name: "Gauntlets of Ogre Power",
slot_category: "hands",
base_modifiers: [
{ "stat" => "strength", "type" => "enhancement", "value" => 2 }
],
description: "Thick leather gauntlets with iron studs that grant a +2 enhancement bonus to Strength."
},
{
name: "Gloves of Swimming and Climbing",
slot_category: "hands",
base_modifiers: [
{ "stat" => "swim", "type" => "competence", "value" => 5 },
{ "stat" => "climb", "type" => "competence", "value" => 5 }
],
description: "Grants a +5 competence bonus on Swim checks and Climb checks."
},

#--- RINGS ---

{
name: "Ring of Protection +1",
slot_category: "ring",
base_modifiers: [
{ "stat" => "armor_class", "type" => "deflection", "value" => 1 }
],
description: "Continually protects the wearer with a +1 deflection bonus to Armor Class."
},
{
name: "Ring of Protection +2",
slot_category: "ring",
base_modifiers: [
{ "stat" => "armor_class", "type" => "deflection", "value" => 2 }
],
description: "Continually protects the wearer with a +2 deflection bonus to Armor Class."
},
{
name: "Ring of Protection +3",
slot_category: "ring",
base_modifiers: [
{ "stat" => "armor_class", "type" => "deflection", "value" => 3 }
],
description: "Continually protects the wearer with a +3 deflection bonus to Armor Class."
},
{
name: "Ring of Blinking",
slot_category: "ring",
base_modifiers: [
{ "stat" => "specAbil", "type" => "item", "value" => "On command, makes the wearer blink as with the blink spell." }
],
description: "On command, this ring makes the wearer blink, as with the blink spell (CL 7th)."
},
{
name: "Ring of Telekinesis",
slot_category: "ring",
base_modifiers: [
{ "stat" => "specAbil", "type" => "item", "value" => "Allows the caster to use telekinesis on command." }
],
description: "Allows the caster to use the spell telekinesis on command (CL 9th)."
},
{
name: "Ring of Feather Falling",
slot_category: "ring",
base_modifiers: [
{ "stat" => "specAbil", "type" => "item", "value" => "Acts like feather fall immediately if wearer falls more than 5 feet." }
],
description: "Activates immediately like a feather fall spell if the wearer falls more than 5 feet."
},
{
name: "Ring of Freedom of Movement",
slot_category: "ring",
base_modifiers: [
{ "stat" => "specAbil", "type" => "item", "value" => "Continually under the effect of freedom of movement." }
],
description: "Allows the wearer to act as if continually under the effect of a freedom of movement spell."
},
{
name: "Ring of Force Shield",
slot_category: "ring",
base_modifiers: [
{ "stat" => "armor_class", "type" => "shield", "value" => 2 }
],
description: "Generates a weightless wall of force wielded as a heavy shield (+2 shield bonus to AC, 0 ACP)."
},

#--- WAIST ---

{
name: "Belt of Giant Strength +4",
slot_category: "waist",
base_modifiers: [
{ "stat" => "strength", "type" => "enhancement", "value" => 4 }
],
description: "A thick leather belt studded with iron plates that grants a +4 enhancement bonus to Strength."
},
{
name: "Belt of Giant Strength +6",
slot_category: "waist",
base_modifiers: [
{ "stat" => "strength", "type" => "enhancement", "value" => 6 }
],
description: "A thick leather belt studded with iron plates that grants a +6 enhancement bonus to Strength."
},
{
name: "Monk's Belt",
slot_category: "waist",
base_modifiers: [
{ "stat" => "armor_class", "type" => "untyped", "value" => 1 },
{ "stat" => "specAbil", "type" => "item", "value" => "AC and unarmed damage treated as a monk 5 levels higher (+1 untyped AC bonus)." }
],
description: "Simple rope belt that grants +1 untyped AC bonus and improves unarmed damage."
},

#--- FEET ---

{
name: "Boots of Speed",
slot_category: "feet",
base_modifiers: [
{ "stat" => "armor_class", "type" => "dodge", "value" => 1 },
{ "stat" => "reflex", "type" => "dodge", "value" => 1 },
{ "stat" => "attack_roll", "type" => "untyped", "value" => 1 },
{ "stat" => "specAbil", "type" => "item", "value" => "Haste for up to 10 rounds/day (+1 attack, +1 dodge AC/Reflex, +30 ft. speed, extra attack)." }
],
description: "Click heels as a free action for haste up to 10 rounds per day."
},
{
name: "Boots of Elvenkind",
slot_category: "feet",
base_modifiers: [
{ "stat" => "move_silently", "type" => "competence", "value" => 5 }
],
description: "Soft boots that enable the wearer to move quietly, granting a +5 competence bonus on Move Silently checks."
},
{
name: "Boots of Striding and Springing",
slot_category: "feet",
base_modifiers: [
{ "stat" => "jump", "type" => "competence", "value" => 5 },
{ "stat" => "specAbil", "type" => "item", "value" => "+10 ft. enhancement bonus to base land speed." }
],
description: "Increases base land speed by 10 feet and grants a +5 competence bonus on Jump checks."
},
{
name: "Slippers of Spider Climbing",
slot_category: "feet",
base_modifiers: [
{ "stat" => "specAbil", "type" => "item", "value" => "Climb vertical surfaces or upside down at 20 ft. speed with hands free." }
],
description: "Allows the wearer to traverse vertical surfaces or ceilings at a speed of 20 feet."
},

# --- SHIELDS (Equippable in Offhand) ---
{
name: "Buckler",
slot_category: "weapon",
base_modifiers: [
    { "stat" => "armor_class", "type" => "shield", "value" => 1 },
    { "stat" => "armorCheckPenalty", "type" => "shield", "value" => -1 }
],
description: "Small metal shield strapped to the forearm (+1 shield bonus to AC, -1 ACP)."
},
{
name: "Light Steel Shield",
slot_category: "weapon",
base_modifiers: [
    { "stat" => "armor_class", "type" => "shield", "value" => 1 },
    { "stat" => "armorCheckPenalty", "type" => "shield", "value" => -1 }
],
description: "Light shield strapped to the forearm and gripped (+1 shield bonus to AC, -1 ACP)."
},
{
name: "Heavy Steel Shield",
slot_category: "weapon",
base_modifiers: [
    { "stat" => "armor_class", "type" => "shield", "value" => 2 },
    { "stat" => "armorCheckPenalty", "type" => "shield", "value" => -2 }
],
description: "Heavy shield strapped to the forearm and gripped (+2 shield bonus to AC, -2 ACP)."
},
{
name: "Tower Shield",
slot_category: "weapon",
base_modifiers: [
    { "stat" => "armor_class", "type" => "shield", "value" => 4 },
    { "stat" => "maxDex", "type" => "shield", "value" => 2 },
    { "stat" => "armorCheckPenalty", "type" => "shield", "value" => -10 },
    { "stat" => "attack_roll", "type" => "untyped", "value" => -2 }
],
description: "Massive wooden shield (+4 shield bonus to AC, Max Dex +2, -10 ACP, -2 attack penalty)."
},

#--- SLOTLESS / CONSUMABLE SRD ITEMS ---

{
name: "Potion of Cure Light Wounds",
slot_category: nil,
base_modifiers: [],
description: "Restores 1d8 + 1 hit points when consumed."
},
{
name: "Potion of Cure Moderate Wounds",
slot_category: nil,
base_modifiers: [],
description: "Restores 2d8 + 3 hit points when consumed."
},
{
name: "Potion of Haste",
slot_category: nil,
base_modifiers: [],
description: "Grants the effects of haste for 5 rounds when consumed."
},
{
name: "Handy Haversack",
slot_category: nil,
base_modifiers: [],
description: "Extradimensional backpack with two side pouches (20 lb. capacity each) and a central pack (80 lb. capacity)."
},
{
name: "Stone of Good Luck (Luckstone)",
slot_category: nil,
base_modifiers: [
{ "stat" => "fortitude", "type" => "luck", "value" => 1 },
{ "stat" => "reflex", "type" => "luck", "value" => 1 },
{ "stat" => "will", "type" => "luck", "value" => 1 }
],
description: "Polished agate granting a +1 luck bonus on saving throws, ability checks, and skill checks while carried."
}
]

srd_items.each do |attrs|
item = Item.find_or_initialize_by(name: attrs[:name])
item.update!(
slot_category: attrs[:slot_category],
base_modifiers: attrs[:base_modifiers],
description: attrs[:description]
)
end
puts "SRD Items seeded: #{Item.count}"
