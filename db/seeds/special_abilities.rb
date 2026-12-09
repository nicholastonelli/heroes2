puts "Seeding D&D 3.5e SRD Weapon Special Abilities..."

weapon_abilities = [
  # +1 Bonus Equivalent
  {
    name: "Flaming",
    category: "weapon",
    bonus_equivalent: 1,
    modifiers: [{ "stat" => "extraDamage", "type" => "fire", "value" => "+1d6 fire" }],
    description: "Upon command, a flaming weapon is sheathed in fire and deals an extra 1d6 points of fire damage on a successful hit."
  },
  {
    name: "Frost",
    category: "weapon",
    bonus_equivalent: 1,
    modifiers: [{ "stat" => "extraDamage", "type" => "cold", "value" => "+1d6 cold" }],
    description: "Upon command, a frost weapon is sheathed in icy cold and deals an extra 1d6 points of cold damage on a successful hit."
  },
  {
    name: "Shock",
    category: "weapon",
    bonus_equivalent: 1,
    modifiers: [{ "stat" => "extraDamage", "type" => "electricity", "value" => "+1d6 electricity" }],
    description: "Upon command, a shock weapon is sheathed in crackling electricity and deals an extra 1d6 points of electricity damage on a successful hit."
  },
  {
    name: "Keen",
    category: "weapon",
    bonus_equivalent: 1,
    modifiers: [{ "stat" => "specAbil", "type" => "weapon", "value" => "Keen: Threat range of this piercing or slashing weapon is doubled." }],
    description: "Doubles the threat range of a piercing or slashing weapon (does not stack with Improved Critical)."
  },
  {
    name: "Ghost Touch",
    category: "weapon",
    bonus_equivalent: 1,
    modifiers: [{ "stat" => "specAbil", "type" => "weapon", "value" => "Ghost Touch: Deals damage normally against incorporeal creatures." }],
    description: "Deals damage normally against incorporeal creatures, regardless of bonus."
  },
  {
    name: "Merciful",
    category: "weapon",
    bonus_equivalent: 1,
    modifiers: [{ "stat" => "extraDamage", "type" => "nonlethal", "value" => "+1d6 nonlethal" }],
    description: "Deals an extra 1d6 points of damage, and all damage dealt by the weapon is nonlethal."
  },
  {
    name: "Returning",
    category: "weapon",
    bonus_equivalent: 1,
    modifiers: [{ "stat" => "specAbil", "type" => "weapon", "value" => "Returning: Flies back to the thrower just before their next turn." }],
    description: "Can only be placed on a weapon that can be thrown; returns through the air to the creature that threw it."
  },
  {
    name: "Bane",
    category: "weapon",
    bonus_equivalent: 1,
    modifiers: [{ "stat" => "specAbil", "type" => "weapon", "value" => "Bane: +2 higher enhancement bonus and +2d6 damage against designated foe type." }],
    description: "Excels at attacking one type or subtype of creature (+2 higher enhancement and +2d6 bonus damage against designated foes)."
  },
  {
    name: "Defending",
    category: "weapon",
    bonus_equivalent: 1,
    modifiers: [{ "stat" => "specAbil", "type" => "weapon", "value" => "Defending: Transfer some or all of the sword's enhancement bonus to AC as a bonus that stacks with all others." }],
    description: "Allows the wielder to transfer some or all of the weapon's enhancement bonus to their AC."
  },

  # +2 Bonus Equivalent
  {
    name: "Flaming Burst",
    category: "weapon",
    bonus_equivalent: 2,
    modifiers: [{ "stat" => "extraDamage", "type" => "fire", "value" => "+1d6 fire (+1d10/+2d10/+3d10 on crit)" }],
    description: "Functions as a flaming weapon that also explodes with flame upon striking a successful critical hit."
  },
  {
    name: "Icy Burst",
    category: "weapon",
    bonus_equivalent: 2,
    modifiers: [{ "stat" => "extraDamage", "type" => "cold", "value" => "+1d6 cold (+1d10/+2d10/+3d10 on crit)" }],
    description: "Functions as a frost weapon that also explodes with frost upon striking a successful critical hit."
  },
  {
    name: "Shocking Burst",
    category: "weapon",
    bonus_equivalent: 2,
    modifiers: [{ "stat" => "extraDamage", "type" => "electricity", "value" => "+1d6 electricity (+1d10/+2d10/+3d10 on crit)" }],
    description: "Functions as a shock weapon that also explodes with electricity upon striking a successful critical hit."
  },
  {
    name: "Holy",
    category: "weapon",
    bonus_equivalent: 2,
    modifiers: [{ "stat" => "extraDamage", "type" => "holy", "value" => "+2d6 vs. evil" }],
    description: "Imbued with holy power; deals an extra 2d6 points of damage against all of evil alignment."
  },
  {
    name: "Unholy",
    category: "weapon",
    bonus_equivalent: 2,
    modifiers: [{ "stat" => "extraDamage", "type" => "unholy", "value" => "+2d6 vs. good" }],
    description: "Imbued with unholy power; deals an extra 2d6 points of damage against all of good alignment."
  },
  {
    name: "Wounding",
    category: "weapon",
    bonus_equivalent: 2,
    modifiers: [{ "stat" => "specAbil", "type" => "weapon", "value" => "Wounding: Deals 1 point of Constitution damage from blood loss when it hits a creature." }],
    description: "Deals 1 point of Constitution damage from blood loss on each successful hit."
  },

  # +3 Bonus Equivalent
  {
    name: "Speed",
    category: "weapon",
    bonus_equivalent: 3,
    modifiers: [{ "stat" => "specAbil", "type" => "weapon", "value" => "Speed: Grants 1 extra attack at highest attack bonus during a full attack (does not stack with haste)." }],
    description: "When making a full attack action, the wielder may make one extra attack with it at their highest base attack bonus."
  },

  # +5 Bonus Equivalent
  {
    name: "Vorpal",
    category: "weapon",
    bonus_equivalent: 5,
    modifiers: [{ "stat" => "specAbil", "type" => "weapon", "value" => "Vorpal: Upon a roll of natural 20 (followed by confirmed crit), severs opponent's head." }],
    description: "This potent and feared ability allows the weapon to sever the heads of those it strikes on a natural 20 critical hit."
  }
]

weapon_abilities.each do |attrs|
  sa = SpecialAbility.find_or_initialize_by(name: attrs[:name])
  sa.update!(
    category: attrs[:category],
    bonus_equivalent: attrs[:bonus_equivalent],
    modifiers: attrs[:modifiers],
    description: attrs[:description]
  )
end

puts "Special Abilities seeded: #{SpecialAbility.count}"
