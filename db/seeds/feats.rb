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
  },
  {
    name: "Great Fortitude",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Fortitude saving throws.",
    modifiers: [ { "stat" => "fortitude", "type" => "untyped", "value" => 2 } ]
  },
  {
    name: "Iron Will",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Will saving throws.",
    modifiers: [ { "stat" => "will", "type" => "untyped", "value" => 2 } ]
  },
  {
    name: "Lightning Reflexes",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Reflex saving throws.",
    modifiers: [ { "stat" => "reflex", "type" => "untyped", "value" => 2 } ]
  },
  {
    name: "Toughness",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You gain +3 hit points. You may gain this feat multiple times; its effects stack.",
    modifiers: [ { "stat" => "hp", "type" => "untyped", "value" => 3 } ]
  },
  {
    name: "Acrobatic",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Jump checks and Tumble checks.",
    modifiers: [
      { "stat" => "jump", "type" => "untyped", "value" => 2 },
      { "stat" => "tumble", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Agile",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Balance checks and Escape Artist checks.",
    modifiers: [
      { "stat" => "balance", "type" => "untyped", "value" => 2 },
      { "stat" => "escape_artist", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Alertness",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Listen checks and Spot checks.",
    modifiers: [
      { "stat" => "listen", "type" => "untyped", "value" => 2 },
      { "stat" => "spot", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Animal Affinity",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Handle Animal checks and Ride checks.",
    modifiers: [
      { "stat" => "handle_animal", "type" => "untyped", "value" => 2 },
      { "stat" => "ride", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Athletic",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Climb checks and Swim checks.",
    modifiers: [
      { "stat" => "climb", "type" => "untyped", "value" => 2 },
      { "stat" => "swim", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Deceitful",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Disguise checks and Forgery checks.",
    modifiers: [
      { "stat" => "disguise", "type" => "untyped", "value" => 2 },
      { "stat" => "forgery", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Deft Hands",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Sleight of Hand checks and Use Rope checks.",
    modifiers: [
      { "stat" => "sleight_of_hand", "type" => "untyped", "value" => 2 },
      { "stat" => "use_rope", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Diligent",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Appraise checks and Decipher Script checks.",
    modifiers: [
      { "stat" => "appraise", "type" => "untyped", "value" => 2 },
      { "stat" => "decipher_script", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Investigator",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Gather Information checks and Search checks.",
    modifiers: [
      { "stat" => "gather_information", "type" => "untyped", "value" => 2 },
      { "stat" => "search", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Magical Aptitude",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Spellcraft checks and Use Magic Device checks.",
    modifiers: [
      { "stat" => "spellcraft", "type" => "untyped", "value" => 2 },
      { "stat" => "use_magic_device", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Negotiator",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Diplomacy checks and Sense Motive checks.",
    modifiers: [
      { "stat" => "diplomacy", "type" => "untyped", "value" => 2 },
      { "stat" => "sense_motive", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Nimble Fingers",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Disable Device checks and Open Lock checks.",
    modifiers: [
      { "stat" => "disable_device", "type" => "untyped", "value" => 2 },
      { "stat" => "open_lock", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Persuasive",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Bluff checks and Intimidate checks.",
    modifiers: [
      { "stat" => "bluff", "type" => "untyped", "value" => 2 },
      { "stat" => "intimidate", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Self-Sufficient",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Heal checks and Survival checks.",
    modifiers: [
      { "stat" => "heal", "type" => "untyped", "value" => 2 },
      { "stat" => "survival", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Stealthy",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Hide checks and Move Silently checks.",
    modifiers: [
      { "stat" => "hide", "type" => "untyped", "value" => 2 },
      { "stat" => "move_silently", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Greater Two-Weapon Fighting",
    key: "gtwff",
    category: "General",
    prerequisites: "Dex 19, Improved Two-Weapon Fighting, Two-Weapon Fighting, BAB +11",
    description: "You get a third attack with your off-hand weapon, albeit at a -10 penalty.",
    modifiers: []
  },
  {
    name: "Two-Weapon Defense",
    key: "twd",
    category: "General",
    prerequisites: "Dex 15, Two-Weapon Fighting",
    description: "When wielding a double weapon or two weapons (not including natural weapons or unarmed strikes), you gain a +1 shield bonus to your AC. When you are fighting defensively or using the total defense action, this shield bonus increases to +2.",
    modifiers: []
  },
  {
    name: "Weapon Focus",
    key: "wpnFocus",
    category: "General",
    prerequisites: "Proficiency with selected weapon, BAB +1",
    description: "You gain a +1 bonus on all attack rolls you make using the selected weapon. Enter the chosen weapon name in Notes.",
    modifiers: []
  },
  {
    name: "Weapon Specialization",
    key: "wpnSpec",
    category: "General",
    prerequisites: "Proficiency with selected weapon, Weapon Focus with selected weapon, fighter level 4th",
    description: "You gain a +2 bonus on all damage rolls you make using the selected weapon. Enter the chosen weapon name in Notes.",
    modifiers: []
  },
  {
    name: "Greater Weapon Focus",
    key: "gtWpnFocus",
    category: "General",
    prerequisites: "Proficiency with selected weapon, Weapon Focus with selected weapon, fighter level 8th",
    description: "You gain an additional +1 bonus on all attack rolls you make using the selected weapon (stacks with Weapon Focus). Enter the chosen weapon name in Notes.",
    modifiers: []
  },
  {
    name: "Greater Weapon Specialization",
    key: "gtWpnSpec",
    category: "General",
    prerequisites: "Proficiency with selected weapon, Greater Weapon Focus with selected weapon, Weapon Focus with selected weapon, Weapon Specialization with selected weapon, fighter level 12th",
    description: "You gain an additional +2 bonus on all damage rolls you make using the selected weapon (stacks with Weapon Specialization). Enter the chosen weapon name in Notes.",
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
