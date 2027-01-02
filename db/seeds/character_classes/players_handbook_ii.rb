# db/seeds/character_classes/players_handbook_ii.rb
players_handbook_ii_classes = [
  {
    name: "Beguiler",
    key: "beguiler",
    category: "Base",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb concentration craft decipher_script diplomacy
      disable_device disguise escape_artist forgery gather_information hide jump
      knowledge_arcana knowledge_local listen move_silently open_lock profession
      search sense_motive sleight_of_hand speak_language spellcraft spot swim tumble use_magic_device
    ],
    prerequisites: nil,
    description: "Enchantment and illusion master who casts spontaneously from the entire Beguiler spell list (Int-based), casts in light armor without arcane spell failure, finds traps like a rogue, and penalizes flat-footed foes' saves via Cloaked Casting.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Armored Mage (Light), Spontaneous Arcane Casting (Int), & Trapfinding", "name" => "Armored Mage (Light) & Trapfinding" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Cloaked Casting (+1 DC vs flat-footed foes) & Surprise Casting (feint as move action)", "name" => "Cloaked Casting (+1 DC) & Surprise Casting" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Advanced Learning (1st Enchantment/Illusion)", "name" => "Advanced Learning (1st)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Silent Spell (Bonus Feat)", "name" => "Silent Spell" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Surprise Casting (feint as swift action)", "name" => "Surprise Casting (Swift Action)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Advanced Learning (2nd Enchantment/Illusion)", "name" => "Advanced Learning (2nd)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Cloaked Casting (+2 spell penetration vs flat-footed foes)", "name" => "Cloaked Casting (+2 Penetration)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Still Spell (Bonus Feat)", "name" => "Still Spell" },
      { "level" => 11, "stat" => "specAbil", "value" => "Advanced Learning (3rd Enchantment/Illusion)", "name" => "Advanced Learning (3rd)" },
      { "level" => 14, "stat" => "specAbil", "value" => "Cloaked Casting (+2 DC vs flat-footed foes)", "name" => "Cloaked Casting (+2 DC)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Advanced Learning (4th Enchantment/Illusion)", "name" => "Advanced Learning (4th)" },
      { "level" => 19, "stat" => "specAbil", "value" => "Advanced Learning (5th Enchantment/Illusion)", "name" => "Advanced Learning (5th)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Cloaked Casting (automatically overcome SR of flat-footed foes)", "name" => "Cloaked Casting (Ignore SR)" }
    ]
  },
  {
    name: "Dragon Shaman",
    key: "dragon_shaman",
    category: "Base",
    hit_die: 10,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft diplomacy handle_animal heal intimidate
      knowledge_arcana knowledge_nature listen search sense_motive spot swim
    ],
    prerequisites: nil,
    description: "Draconic totem warrior who projects continuous Draconic Auras to empower allies, breathes elemental cones/lines, heals wounds with Touch of Vitality, gains energy immunity, and grows dragon wings.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Draconic Aura +1 (3 auras known) & Totem Dragon", "name" => "Draconic Aura +1 & Totem Dragon" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Skill Focus (Totem Class Skill)", "name" => "Skill Focus (Totem)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Breath Weapon (2d6, 1d4-round recharge) & Draconic Resolve (immune to sleep/paralysis/frightful presence)", "name" => "Breath Weapon (2d6) & Draconic Resolve" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Draconic Aura +2 (4 auras known)", "name" => "Draconic Aura +2" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Touch of Vitality (heal 2 x class level x Cha mod HP/day)", "name" => "Touch of Vitality" },
      { "level" => 7,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Natural Armor +1" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Breath Weapon (4d6) & Skill Focus (2nd Totem Skill)", "name" => "Breath Weapon (4d6)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Energy Immunity (totem dragon element)", "name" => "Energy Immunity" },
      { "level" => 10, "stat" => "specAbil", "value" => "Draconic Aura +3 (5 auras known)", "name" => "Draconic Aura +3" },
      { "level" => 11, "stat" => "specAbil", "value" => "Touch of Vitality (remove conditions)", "name" => "Touch of Vitality (Conditions)" },
      { "level" => 12, "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Natural Armor +2 & Breath Weapon (6d6)" },
      { "level" => 13, "stat" => "specAbil", "value" => "Draconic Adaptation (totem dragon SLA at will)", "name" => "Draconic Adaptation" },
      { "level" => 15, "stat" => "specAbil", "value" => "Draconic Aura +4 (6 auras known)", "name" => "Draconic Aura +4" },
      { "level" => 16, "stat" => "specAbil", "value" => "Breath Weapon (8d6) & Skill Focus (3rd Totem Skill)", "name" => "Breath Weapon (8d6)" },
      { "level" => 17, "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Natural Armor +3" },
      { "level" => 19, "stat" => "specAbil", "value" => "Draconic Wings (Fly 60 ft., good)", "name" => "Draconic Wings" },
      { "level" => 20, "stat" => "specAbil", "value" => "Draconic Aura +5 (7 auras known), Breath Weapon (10d6), & Commune with Dragon Spirit", "name" => "Draconic Aura +5 & Breath (10d6)" }
    ]
  },
  {
    name: "Duskblade",
    key: "duskblade",
    category: "Base",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft decipher_script jump knowledge_arcana
      knowledge_architecture knowledge_dungeoneering knowledge_geography
      knowledge_history knowledge_local knowledge_nature knowledge_nobility
      knowledge_religion knowledge_planes ride sense_motive spellcraft swim
    ],
    prerequisites: nil,
    description: "Elven-tradition arcane warrior with full BAB, 1st- to 5th-level spontaneous arcane casting (Int-based), armored casting up to medium armor and heavy shields, Arcane Channeling, and Quick Cast.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Arcane Attunement, Armored Mage (Light), & Spontaneous Arcane Casting (Int)", "name" => "Arcane Attunement & Armored Mage (Light)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Combat Casting (Bonus Feat)", "name" => "Combat Casting" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Arcane Channeling (deliver touch spell via standard melee attack)", "name" => "Arcane Channeling" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Armored Mage (Medium)", "name" => "Armored Mage (Medium)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Quick Cast (1/day, cast any duskblade spell as swift action)", "name" => "Quick Cast (1/day)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Spell Power +2 (bonus to overcome SR after melee hit)", "name" => "Spell Power +2" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Armored Mage (Heavy Shield)", "name" => "Armored Mage (Heavy Shield)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Quick Cast (2/day)", "name" => "Quick Cast (2/day)" },
      { "level" => 11, "stat" => "specAbil", "value" => "Spell Power +3", "name" => "Spell Power +3" },
      { "level" => 13, "stat" => "specAbil", "value" => "Arcane Channeling (Full Attack — discharge touch spell into every target hit)", "name" => "Arcane Channeling (Full Attack)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Quick Cast (3/day)", "name" => "Quick Cast (3/day)" },
      { "level" => 16, "stat" => "specAbil", "value" => "Spell Power +4", "name" => "Spell Power +4" },
      { "level" => 18, "stat" => "specAbil", "value" => "Spell Power +5", "name" => "Spell Power +5" },
      { "level" => 20, "stat" => "specAbil", "value" => "Quick Cast (4/day)", "name" => "Quick Cast (4/day)" }
    ]
  },
  {
    name: "Knight",
    key: "knight",
    category: "Base",
    hit_die: 12,
    bab_progression: "full",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb handle_animal intimidate jump knowledge_nobility ride swim
    ],
    prerequisites: "Any lawful alignment",
    description: "Honorable heavy-cavalry defender with d12 Hit Dice and full BAB who compels foes to duel via Knight's Challenge, turns adjacent squares into difficult terrain (Bulwark of Defense), ignores armor speed penalties, and refuses to fall below 1 HP (Loyal Beyond Death).",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Fighting Challenge +1, Knight's Challenge, & Knight's Code", "name" => "Fighting Challenge +1 & Knight's Challenge" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Mounted Combat (Bonus Feat) & Shield Block +1", "name" => "Mounted Combat & Shield Block +1" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Bulwark of Defense (threatened squares count as difficult terrain)", "name" => "Bulwark of Defense" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Armor Mastery (Medium — full speed) & Test of Mettle (compel foes to attack you)", "name" => "Armor Mastery (Medium) & Test of Mettle" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Bonus Feat (Mounted) & Vigilant Defender (+4 enemy Tumble DC)", "name" => "Bonus Feat & Vigilant Defender" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Shield Ally (absorb half damage meant for adjacent ally)", "name" => "Shield Ally" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Fighting Challenge +2 & Shield Block +2", "name" => "Fighting Challenge +2 & Shield Block +2" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Call to Battle (allies reroll fear saves)", "name" => "Call to Battle" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Armor Mastery (Heavy — full speed)", "name" => "Armor Mastery (Heavy)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Bonus Feat (Mounted)", "name" => "Bonus Feat (10th)" },
      { "level" => 11, "stat" => "specAbil", "value" => "Bond of Loyalty (reroll failed Will save vs mind-affecting)", "name" => "Bond of Loyalty" },
      { "level" => 12, "stat" => "specAbil", "value" => "Dauntless (diehard/stay conscious below 0 HP) & Shield Block +3", "name" => "Dauntless & Shield Block +3" },
      { "level" => 13, "stat" => "specAbil", "value" => "Fighting Challenge +3", "name" => "Fighting Challenge +3" },
      { "level" => 14, "stat" => "specAbil", "value" => "Improved Shield Ally (absorb full damage for adjacent ally)", "name" => "Improved Shield Ally" },
      { "level" => 15, "stat" => "specAbil", "value" => "Bonus Feat (Mounted)", "name" => "Bonus Feat (15th)" },
      { "level" => 16, "stat" => "specAbil", "value" => "Impetuous Endurance (natural 1 on save is not automatic failure)", "name" => "Impetuous Endurance" },
      { "level" => 17, "stat" => "specAbil", "value" => "Shield Block +4", "name" => "Shield Block +4" },
      { "level" => 19, "stat" => "specAbil", "value" => "Fighting Challenge +4", "name" => "Fighting Challenge +4" },
      { "level" => 20, "stat" => "specAbil", "value" => "Loyal Beyond Death (spend Knight's Challenge to stay alive below -9 HP)", "name" => "Loyal Beyond Death" }
    ]
  }
]

CharacterClassSeeder.seed_book("Player's Handbook II", players_handbook_ii_classes)
