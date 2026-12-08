require 'pathname'

path = Pathname.new File.join Rails.root, 'db', 'seeds', 'templates'


# db/seeds/items.rb
puts "Seeding D&D 3.5e Open SRD Items..."

srd_items = [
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
  },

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
  },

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

  # --- ARMS (Bracers) ---
  {
    name: "Bracers of Armor +1",
    slot_category: "arms",
    base_modifiers: [
      { "stat" => "armor_class", "type" => "armor", "value" => 1 }
    ],
    description: "Surrounds the wearer with an invisible field of force, providing a +1 armor bonus to AC."
  },
  {
    name: "Bracers of Armor +2",
    slot_category: "arms",
    base_modifiers: [
      { "stat" => "armor_class", "type" => "armor", "value" => 2 }
    ],
    description: "Surrounds the wearer with an invisible field of force, providing a +2 armor bonus to AC."
  },
  {
    name: "Bracers of Armor +4",
    slot_category: "arms",
    base_modifiers: [
      { "stat" => "armor_class", "type" => "armor", "value" => 4 }
    ],
    description: "Surrounds the wearer with an invisible field of force, providing a +4 armor bonus to AC."
  },
  {
    name: "Bracers of Archery, Lesser",
    slot_category: "arms",
    base_modifiers: [
      { "stat" => "ranged_attack_roll", "type" => "competence", "value" => 1 }
    ],
    description: "Grants a +1 competence bonus on attack rolls when using any bow (except crossbows)."
  },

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
    { "stat" => "armorCheckPenalty", "type" => "shield", "value" => -10 }
],
description: "Massive wooden shield (+4 shield bonus to AC, Max Dex +2, -10 ACP, -2 attack penalty)."
},

#--- WEAPONS (D&D 3.5e SRD Weapons) ---

{
name: "Unarmed Strike",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d3 bludgeoning" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => true }
],
description: "Light simple melee strike (1d3 bludgeoning, x2 crit, Finesse-compatible)."
},
{
name: "Dagger",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d4 piercing" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => true }
],
description: "Light simple piercing/slashing weapon (1d4 damage, 19-20/x2 crit, 10 ft. range increment)."
},
{
name: "Shortsword",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d6 piercing" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => true }
],
description: "Light martial piercing weapon (1d6 damage, 19-20/x2 crit, Finesse-compatible)."
},
{
name: "Rapier",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d6 piercing" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => true }
],
description: "One-handed martial piercing weapon (1d6 damage, 18-20/x2 crit, usable with Weapon Finesse)."
},
{
name: "Scimitar",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d6 slashing" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => false }
],
description: "One-handed martial slashing weapon (1d6 damage, 18-20/x2 crit)."
},
{
name: "Longsword",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d8 slashing" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => false }
],
description: "One-handed martial slashing weapon (1d8 damage, 19-20/x2 crit)."
},
{
name: "Guisarme",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "2d4 slashing" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => false },
{ "stat" => "twoHanded", "type" => "weapon", "value" => true }
],
description: "Two-handed martial reach polearm (2d4 damage, x3 crit, 10 ft. reach, can trip)."
},
{
name: "Greatsword",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "2d6 slashing" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => false },
{ "stat" => "twoHanded", "type" => "weapon", "value" => true }
],
description: "Two-handed martial slashing blade (2d6 damage, 19-20/x2 crit)."
},
{
name: "Shortbow",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d6 piercing" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => true },
{ "stat" => "twoHanded", "type" => "weapon", "value" => true }
],
description: "Two-handed martial ranged weapon (1d6 damage, x3 crit, 60 ft. range increment)."
},
{
name: "Longbow",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d8 piercing" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => true },
{ "stat" => "twoHanded", "type" => "weapon", "value" => true }
],
description: "Two-handed martial ranged weapon (1d8 damage, x3 crit, 100 ft. range increment)."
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
