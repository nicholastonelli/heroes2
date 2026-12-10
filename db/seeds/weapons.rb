require 'pathname'

path = Pathname.new File.join Rails.root, 'db', 'seeds', 'templates'


weapon_items = [
    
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
name: "Club",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d6 bludgeoning" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => false }
],
description: "A wooden club is so easy to find and fashion that it has no cost."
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
name: "Dagger, punching",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d4 piercing" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => true }
],
description: "This dagger puts the full force of the wielder's punch behind it, making it capable of deadly strikes."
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
}

]

mundane_weapons = [
{
name: "Aspergillum, Heavy",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d8 bludgeoning" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => false },
{ "stat" => "twoHanded", "type" => "weapon", "value" => false }
],
description: "The common aspergillum is a lightweight metal device resembling a small club or light mace with a perforated head for dispensing holy water. Although not a weapon per se, it can be used in combat to deliver ranged touch attacks.
The heavy aspergillum combines the properties of a common aspergillum with those of a heavy mace and is greatly favored by members of the Impilturan church of Ilmater. A heavy aspergillum can hold up to 3 flasks of holy water. In addition to serving as a common aspergillum, it can also be used in melee combat. When a button on the shaft is pressed, tiny holes open in the mace head, allowing holy water to touch a creature struck by the weapon. Each use of the weapon in this manner uses one flask of holy water per attack whether or not the attack is successful. If the wielder has multiple attacks per round with the weapon, the holy water can be released multiple times in one round (but no more than once per attack) until it is depleted. A heavy aspergillum may also be used to make ranged touch attacks with holy water in the manner of a normal aspergillum.
Pouring a flask of holy water into an aspergillum or heavy aspergillum is a standard action that provokes an attack of opportunity."
},
{
name: "Battle Gauntlet",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d3 bludgeoning" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => true },
{ "stat" => "twoHanded", "type" => "weapon", "value" => false }
],
description: "This thick hand of metal covers the forearm and part of the hand. Like gauntlets that come with armor, battle gauntlets allow the wearer to make unarmed strikes as if he were armed. They can be fitted with spikes or blades (making them function as spiked gauntlets or claw bracers). Because battle gauntlet covers the hand and the entire forearm, the wearer cannot wear any other magical gauntlet or bracer on that arm (or items that use those spaces on the body) while wearing battle gauntlets. The price and weight on the Weapons table is for a single battle gauntlet."
},
{
name: "Fauchard",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d8 slashing" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => true },
{ "stat" => "twoHanded", "type" => "weapon", "value" => true }
],
description: "A simple pole arm with a curved, slashing blade, not unlike a gently curved sickle. A fauchard has reach. You can strike opponents 10 feet away with it, but you can't use it against an adjacent foe."
},
{
name: "Gauntlet",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d4 bludgeoning" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => true },
{ "stat" => "twoHanded", "type" => "weapon", "value" => false }
],
description: "These metal gloves protect your hands and let you deal normal damage with unarmed strikes rather than subdual damage. A strike with a gauntlet is otherwise considered an unarmed attack. The cost and weight given are for a single gauntlet. Medium and heavy armors (except breastplate) come with gauntlets."
},
{
name: "Gauntlet, spiked",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d4 piercing" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => true },
{ "stat" => "twoHanded", "type" => "weapon", "value" => false }
],
description: "Your opponent cannot use a disarm action to disarm you of spiked gauntlets. The cost and weight given are for a single gauntlet. An attack with a spiked gauntlet is considered an armed attack."
},
{
name: "Halfspear",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d6 piercing" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => false },
{ "stat" => "twoHanded", "type" => "weapon", "value" => true }
],
description: "The halfspear is small enough for a Small character to use it."
},
{
name: "Longspear",
slot_category: "weapon",
base_modifiers: [
{ "stat" => "weaponDamageDie", "type" => "weapon", "value" => "1d8 piercing" },
{ "stat" => "weaponFinesse", "type" => "weapon", "value" => false },
{ "stat" => "twoHanded", "type" => "weapon", "value" => true }
],
description: "At its simplest, a longspear is little more than a sharp pointed blade mounted on the end of a 10-foot-long pole. A longspear has reach. You can strike opponents 10 feet away with it, but you can't use it against an adjacent foe. If you use a ready action to set a longspear against a charge, you deal double damage on a successful hit against a charging character."
},
]


weapon_items.each do |attrs|
item = Item.find_or_initialize_by(name: attrs[:name])
item.update!(
slot_category: attrs[:slot_category],
base_modifiers: attrs[:base_modifiers],
description: attrs[:description]
)
end

mundane_weapons.each do |attrs|
item = Item.find_or_initialize_by(name: attrs[:name])
item.update!(
slot_category: attrs[:slot_category],
base_modifiers: attrs[:base_modifiers],
description: attrs[:description]
)
end

puts "Weapon Items seeded: #{Item.count}"
