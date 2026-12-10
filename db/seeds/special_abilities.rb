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

armor_and_shield_abilities = [
  # --- ARMOR SPECIAL ABILITIES (+1 to +5) ---
  {
    name: "Light Fortification",
    category: "armor",
    bonus_equivalent: 1,
    modifiers: [{ "stat" => "specAbil", "type" => "armor", "value" => "Light Fortification: 25% chance to negate critical hits and sneak attacks." }],
    description: "Produces a magical force that protects vital areas; 25% chance to turn a critical hit or sneak attack into a normal hit."
  },
  {
    name: "Moderate Fortification",
    category: "armor",
    bonus_equivalent: 3,
    modifiers: [{ "stat" => "specAbil", "type" => "armor", "value" => "Moderate Fortification: 75% chance to negate critical hits and sneak attacks." }],
    description: "75% chance to turn a critical hit or sneak attack into a normal hit."
  },
  {
    name: "Heavy Fortification",
    category: "armor",
    bonus_equivalent: 5,
    modifiers: [{ "stat" => "specAbil", "type" => "armor", "value" => "Heavy Fortification: Immune to critical hits and sneak attacks." }],
    description: "100% immunity to critical hits and sneak attacks."
  },
  {
    name: "Shadow",
    category: "armor",
    bonus_equivalent: 1,
    modifiers: [{ "stat" => "hide", "type" => "competence", "value" => 5 }],
    description: "Blurs the wearer in shadows, granting a +5 competence bonus on Hide checks."
  },
  {
    name: "Silent Moves",
    category: "armor",
    bonus_equivalent: 1,
    modifiers: [{ "stat" => "move_silently", "type" => "competence", "value" => 5 }],
    description: "Muffles the armor, granting a +5 competence bonus on Move Silently checks."
  },
  {
    name: "Slick",
    category: "armor",
    bonus_equivalent: 1,
    modifiers: [{ "stat" => "escape_artist", "type" => "competence", "value" => 5 }],
    description: "Coats the armor in a slippery sheen, granting a +5 competence bonus on Escape Artist checks."
  },
  {
    name: "Glamered",
    category: "armor",
    bonus_equivalent: 1,
    modifiers: [{ "stat" => "specAbil", "type" => "armor", "value" => "Glamered: Command word changes armor to look like normal clothing." }],
    description: "Upon command, the armor changes shape and appearance to assume the form of a normal set of clothing."
  },

  # --- SHIELD SPECIAL ABILITIES (+1 to +3) ---
  {
    name: "Arrow Catching",
    category: "shield",
    bonus_equivalent: 1,
    modifiers: [
      { "stat" => "armor_class", "type" => "deflection", "value" => 1 },
      { "stat" => "specAbil", "type" => "shield", "value" => "Arrow Catching: +1 deflection AC vs. ranged weapons and diverts nearby ranged attacks to wearer." }
    ],
    description: "Attracts ranged weapons to itself; grants +1 deflection bonus to AC against ranged attacks."
  },
  {
    name: "Bashing",
    category: "shield",
    bonus_equivalent: 1,
    modifiers: [{ "stat" => "specAbil", "type" => "shield", "value" => "Bashing: Shield bash deals +1 enhancement damage as a weapon two size categories larger (1d6 light / 1d8 heavy)." }],
    description: "A shield with this ability is designed to perform a shield bash as a +1 weapon dealing two size categories more damage."
  },
  {
    name: "Blinding",
    category: "shield",
    bonus_equivalent: 1,
    modifiers: [{ "stat" => "specAbil", "type" => "shield", "value" => "Blinding: Flash bright light 2/day (DC 14 Reflex or blinded for 1d4 rounds)." }],
    description: "Flashes with a brilliant light up to twice per day upon command, blinding enemies within 20 feet (Reflex DC 14 negates)."
  },
  {
    name: "Arrow Deflection",
    category: "shield",
    bonus_equivalent: 2,
    modifiers: [{ "stat" => "specAbil", "type" => "shield", "value" => "Arrow Deflection: Deflect 1 ranged attack/round with a DC 20 Reflex save." }],
    description: "Protects the wielder as if they had the Deflect Arrows feat (DC 20 Reflex save once per round)."
  },
  {
    name: "Animated",
    category: "shield",
    bonus_equivalent: 2,
    modifiers: [{ "stat" => "specAbil", "type" => "shield", "value" => "Animated: Floats within 2 ft. to protect wielder, freeing both hands." }],
    description: "Upon command, an animated shield floats within 2 feet of the wielder, protecting them as if held while leaving both hands free."
  },
  {
    name: "Reflecting",
    category: "shield",
    bonus_equivalent: 5,
    modifiers: [{ "stat" => "specAbil", "type" => "shield", "value" => "Reflecting: Reflects a targeted spell back at its caster 1/day." }],
    description: "Once per day, this mirror-like shield can reflect a spell back at its caster as spell turning."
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


armor_and_shield_abilities.each do |attrs|
  sa = SpecialAbility.find_or_initialize_by(name: attrs[:name])
  sa.update!(
    category: attrs[:category],
    bonus_equivalent: attrs[:bonus_equivalent],
    modifiers: attrs[:modifiers],
    description: attrs[:description]
  )
end


puts "Special Abilities seeded: #{SpecialAbility.count}"
