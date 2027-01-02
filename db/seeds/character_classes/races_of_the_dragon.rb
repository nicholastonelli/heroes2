# db/seeds/character_classes/races_of_the_dragon.rb
races_of_the_dragon_classes = [
  {
    name: "Disciple of the Eye",
    key: "disciple_of_the_eye",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb concentration diplomacy escape_artist hide jump
      knowledge_arcana knowledge_religion listen move_silently profession
      sense_motive speak_language spot swim tumble
    ],
    prerequisites: "Any lawful alignment, BAB +4, Concentration 8 ranks, Knowledge (arcana) 4 ranks, Speak Draconic, Dragonblood subtype, Improved Unarmed Strike, Flurry of Blows class feature",
    description: "Draconic contemplative monk who stacks levels for monk AC, speed, and unarmed strike while gaining Keen Senses, a paralyzing Glare of the Enraged Dragon, and Blindsense.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Monk Abilities Stack & Keen Senses (Low-Light Vision & Darkvision 60 ft.)", "name" => "Monk Stack & Keen Senses" },
      { "level" => 2, "stat" => "specAbil", "value" => "Glare of the Enraged Dragon (1/day, paralyze target via Stunning Fist)", "name" => "Glare of the Enraged Dragon" },
      { "level" => 3, "stat" => "specAbil", "value" => "Frightful Attack (demoralize foes in 30-ft. radius on flurry hit)", "name" => "Frightful Attack" },
      { "level" => 4, "stat" => "specAbil", "value" => "Blindsense 30 ft.", "name" => "Blindsense 30 ft." },
      { "level" => 5, "stat" => "specAbil", "value" => "Sight of the Wyrm (Blindsight 30 ft. & True Seeing 1/day)", "name" => "Sight of the Wyrm" }
    ]
  },
  {
    name: "Dracolexi",
    key: "dracolexi",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft decipher_script diplomacy intimidate
      knowledge_arcana knowledge_history profession speak_language spellcraft
    ],
    prerequisites: "Knowledge (arcana) 8 ranks, Perform (oratory) 4 ranks, Speak Draconic, Eschew Materials, spontaneous arcane casting (2nd-level spells)",
    description: "Master of Draconic Words of Power (9/10 arcane spellcasting) who speaks resonant Draconic Words to empower, extend, and silence spells on the fly while expanding their spontaneous repertoire.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Bonus Language & Draconic Word (1st — Power Word / Resonant Word)", "name" => "Draconic Word (1st)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Voice in Silence (cast all spells without verbal components)", "name" => "Voice in Silence" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Draconic Word (2nd) & Lore", "name" => "Draconic Word (2nd) & Lore" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Bonus Spells Known (add Power Word spells to class list)", "name" => "Bonus Power Word Spells" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Draconic Word (3rd) & Command (at will vs dragonblood)", "name" => "Draconic Word (3rd) & Command" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Draconic Word (4th)", "name" => "Draconic Word (4th)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Draconic Word (5th)", "name" => "Draconic Word (5th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Word of Awakening (speak two Draconic Words simultaneously)", "name" => "Word of Awakening" }
    ]
  },
  {
    name: "Dragonheart Mage",
    key: "dragonheart_mage",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      appraise bluff concentration craft diplomacy intimidate
      knowledge_arcana profession speak_language spellcraft
    ],
    prerequisites: "Knowledge (arcana) 8 ranks, Speak Draconic, Draconic Heritage, ability to spontaneously cast 1st-level arcane spells",
    description: "Draconic-blooded sorcerer/bard (8/10 arcane spellcasting) who sacrifices spell slots to unleash elemental Draconic Breath cones/lines and gains three bonus Draconic Feats.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Draconic Breath (expend spell slot for 2d6/spell level breath weapon)", "name" => "Draconic Breath" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Bonus Draconic Feat (2nd)", "name" => "Bonus Draconic Feat (2nd)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Spell-Like Ability (1st heritage spell 1/day)", "name" => "Heritage SLA (1st)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Bonus Draconic Feat (6th)", "name" => "Bonus Draconic Feat (6th)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Spell-Like Ability (2nd heritage spell 1/day)", "name" => "Heritage SLA (2nd)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Bonus Draconic Feat (10th) & Improved Draconic Breath (3d6/spell level)", "name" => "Bonus Feat & Improved Draconic Breath" }
    ]
  },
  {
    name: "Dragonkith",
    key: "dragonkith",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      appraise climb craft diplomacy intimidate jump knowledge_arcana ride speak_language swim
    ],
    prerequisites: "BAB +5, Appraise 2 ranks, Knowledge (arcana) 2 ranks, Speak Draconic, Power Attack, must have been accepted as a sworn vassal by a true dragon",
    description: "Sworn mortal champion of a dragon patron with full BAB and d10 Hit Dice who gains draconic scales, claw/bite natural attacks, energy resistance, and Frightful Presence.",
    features: [
      { "level" => 1,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Draconic Scales (+1 Natural Armor) & Dragon Vassal" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Claws & Bite (natural attacks)", "name" => "Claws & Bite" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Energy Resistance 10 (patron dragon element)", "name" => "Energy Resistance 10" },
      { "level" => 4,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Draconic Scales (+2 Natural Armor)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Keen Senses (Darkvision 60 ft. & Blindsense 30 ft.)", "name" => "Keen Senses & Blindsense" },
      { "level" => 7,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Draconic Scales (+3 Natural Armor) & Energy Resistance 20" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Frightful Presence", "name" => "Frightful Presence" },
      { "level" => 10, "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Draconic Wings (Fly 60 ft.) & Scales (+4 Natural Armor)" }
    ]
  },
  {
    name: "Pact-Bound Adept",
    key: "pact_bound_adept",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      appraise bluff concentration craft diplomacy gather_information
      knowledge_arcana knowledge_history profession sense_motive speak_language spellcraft
    ],
    prerequisites: "Bluff 4 ranks, Diplomacy 8 ranks, Knowledge (arcana) 4 ranks, Speak Draconic, Dragonblood subtype, Negotiator",
    description: "Draconic pact-weaver (3/5 arcane or divine spellcasting) who channels the ancient Rite of Rebirth and draconic blood-oaths to bind allies into telepathic, defensive pact-links.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Draconic Pact (link allies for shared saves and telepathic bond)", "name" => "Draconic Pact" },
      { "level" => 2, "stat" => "specAbil", "value" => "Pact Shield (redirect damage or grant +2 deflection AC to pact-mate)", "name" => "Pact Shield" },
      { "level" => 3, "stat" => "specAbil", "value" => "Shared Resistance (extend energy resistance & immunities across pact)", "name" => "Shared Resistance" },
      { "level" => 4, "stat" => "specAbil", "value" => "Pact Retribution (+2d6 damage against foe who harms a pact-mate)", "name" => "Pact Retribution" },
      { "level" => 5, "stat" => "specAbil", "value" => "Dragon's Covenant (teleport to pact-mate's side & cast touch spells through link)", "name" => "Dragon's Covenant" }
    ]
  },
  {
    name: "Singer of Concordance",
    key: "singer_of_concordance",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft diplomacy heal knowledge_arcana knowledge_history
      knowledge_planes knowledge_religion listen perform profession
      sense_motive speak_language spellcraft
    ],
    prerequisites: "Any neutral alignment (NG, LN, N, CN, NE), Knowledge (arcana) 4 ranks, Knowledge (religion) 8 ranks, Perform (sing) 4 ranks, Speak Draconic, Dragonblood subtype, Patron: Io, ability to cast 3rd-level divine spells",
    description: "Harmonic high priest of Io (10/10 divine spellcasting) who unlocks bonus Deity Domains, projects protective Spheres of Concordance, and creates an extra-dimensional Aspect of Concordance sanctuary.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Bonus Domain (Dragon, Knowledge, Magic, Strength, Travel, or Wealth)", "name" => "Bonus Domain (1st)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Sphere of Concordance (Healing — Fast Healing aura for allies)", "name" => "Sphere of Concordance (Healing)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Sphere of Concordance (Protection — +2 sacred AC & saves)", "name" => "Sphere of Concordance (Protection)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Bonus Domain (2nd Io Domain)", "name" => "Bonus Domain (2nd)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Sphere of Concordance (Magic — +2 CL & dispel resistance)", "name" => "Sphere of Concordance (Magic)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Sphere of Concordance (Sanctuary — Globe of Invulnerability aura)", "name" => "Sphere of Concordance (Sanctuary)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Aspect of Concordance (permanent demiplane sanctuary & Dragon Apotheosis)", "name" => "Aspect of Concordance" }
    ]
  }
]

CharacterClassSeeder.seed_book("Races of the Dragon", races_of_the_dragon_classes)
