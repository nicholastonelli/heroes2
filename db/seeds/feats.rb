# db/seeds/feats.rb
puts "Seeding D&D 3.5e Feats..."

core_feats = [
  {
    name: "Two-Weapon Fighting",
    key: "twff",
    category: "General",
    prerequisites: "Dex 15",
    description: "Reduces primary hand penalty by 2 and offhand penalty by 6 when fighting with two weapons.",
    modifiers: []
  },
  {
    name: "Improved Two-Weapon Fighting",
    key: "itwff",
    category: "General",
    prerequisites: "Dex 17, Two-Weapon Fighting, BAB +6",
    description: "Grants a second offhand attack at a -5 penalty during a full attack.",
    modifiers: []
  },
  {
    name: "Snap Kick",
    key: "snpk",
    category: "General",
    prerequisites: "Improved Unarmed Strike, BAB +6",
    description: "When making melee attacks, make one extra unarmed strike at highest BAB, taking a -2 penalty on all attacks.",
    modifiers: []
  },
  {
    name: "Dervish Dance",
    key: "dance",
    category: "Combat",
    prerequisites: "Dex 13, Weapon Finesse, Perform (dance) 2 ranks",
    description: "Grants a +2 bonus on melee attack rolls when fighting in a dervish dance.",
    modifiers: []
  },
  {
    name: "Weapon Finesse",
    key: "finesse",
    category: "General",
    prerequisites: "BAB +1",
    description: "Use Dexterity modifier instead of Strength modifier on attack rolls with light weapons and rapiers.",
    modifiers: []
  },
  {
    name: "Improved Initiative",
    key: "init",
    category: "General",
    prerequisites: nil,
    description: "Grants a +4 bonus on initiative checks.",
    modifiers: [ { "stat" => "initiative", "type" => "untyped", "value" => 4 } ]
  },
  {
    name: "Dodge",
    key: "dodge",
    category: "General",
    prerequisites: "Dex 13",
    description: "Grants a +1 dodge bonus to Armor Class.",
    modifiers: [ { "stat" => "armor_class", "type" => "dodge", "value" => 1 } ]
  },
  {
    name: "Power Attack",
    key: "powerAtk",
    category: "General",
    prerequisites: "Str 13",
    description: "Subtract a number from all melee attack rolls (up to your BAB) and add the same number to melee damage rolls (x2 for two-handed melee weapons; no bonus on light weapons).",
    modifiers: []
  },
  {
    name: "Combat Expertise",
    key: "combatExp",
    category: "General",
    prerequisites: "Int 13",
    description: "Subtract a number from all attack rolls (up to +5, not exceeding BAB) to add the same number as a dodge bonus to Armor Class.",
    modifiers: []
  }
]

core_feats.each do |attrs|
  feat = Feat.find_or_initialize_by(name: attrs[:name])
  feat.update!(attrs)
end

puts "Feats seeded: #{Feat.count}"

# ==========================================
# ASSIGN STARTING FEATS TO PHEARON & AVERY
# ==========================================


if (phearon = Character.find_by(name: "Phearon"))
  phearon_starting_feats = [
    { name: "Weapon Finesse", notes: "Applies Dex to Rapier, Shortsword, and Dagger attacks" },
    { name: "Two-Weapon Fighting", notes: "Reduces dual-wielding penalties" },
    { name: "Improved Initiative", notes: "+4 Initiative bonus" },
    { name: "Dodge", notes: "+1 Dodge bonus to AC" }
  ]

  phearon_starting_feats.each do |entry|
    feat = Feat.find_by!(name: entry[:name])
    cf = phearon.character_feats.find_or_initialize_by(feat: feat)
    cf.update!(notes: entry[:notes])
  end
  puts "Assigned #{phearon.feats.count} starting feats to Phearon."
end

if (avery = Character.find_by(name: "Avery"))
  avery_starting_feats = [
    { name: "Weapon Finesse", notes: "Applies Dex to Rapier, Shortsword, and Dagger attacks" },
    { name: "Two-Weapon Fighting", notes: "Primary dual-wield style" },
    { name: "Improved Two-Weapon Fighting", notes: "Grants extra offhand attack at -5" },
    { name: "Snap Kick", notes: "Bonus unarmed strike during melee attacks" },
    { name: "Dervish Dance", notes: "Unlocks Dervish Dance combat stance (+2 melee attack)" }
  ]

  avery_starting_feats.each do |entry|
    feat = Feat.find_by!(name: entry[:name])
    cf = avery.character_feats.find_or_initialize_by(feat: feat)
    cf.update!(notes: entry[:notes])
  end
  puts "Assigned #{avery.feats.count} starting feats to Avery."
end
