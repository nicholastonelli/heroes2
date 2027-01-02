# db/seeds/character_classes/dragon_magic.rb
dragon_magic_classes = [
  {
    name: "Dragonfire Adept",
    key: "dragonfire_adept",
    category: "Base",
    hit_die: 8,
    bab_progression: "half",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      appraise bluff climb concentration craft diplomacy intimidate
      knowledge_arcana knowledge_architecture knowledge_dungeoneering
      knowledge_geography knowledge_history knowledge_local knowledge_nature
      knowledge_nobility knowledge_religion knowledge_planes listen search
      sense_motive speak_language spellcraft spot use_magic_device
    ],
    prerequisites: nil,
    description: "Draconic invocation-wielder who unleashes an at-will elemental Breath Weapon (1d6 to 9d6) shaped by Breath Effects (Slow, Sleep, Cloud, Fivefold Breath of Tiamat), gains natural armor scales and damage reduction, and uses draconic invocations.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Breath Weapon (1d6, at will), Dragontouched (Bonus Feat), & Invocation (Least)", "name" => "Breath Weapon (1d6) & Dragontouched" },
      { "level" => 2,  "stat" => "natural_armor", "type" => "untyped", "value" => 2, "name" => "Scales (+2 Natural Armor) & Breath Effect (1st)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Breath Weapon (2d6)", "name" => "Breath Weapon (2d6)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Breath Weapon (3d6) & Breath Effect (2nd)", "name" => "Breath Weapon (3d6) & Breath Effect (2nd)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Damage Reduction 2/magic & Invocation (Lesser)", "name" => "DR 2/magic & Lesser Invocation" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Breath Weapon (4d6)", "name" => "Breath Weapon (4d6)" },
      { "level" => 8,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Scales (+3 Natural Armor)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Breath Weapon (5d6)", "name" => "Breath Weapon (5d6)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Breath Effect (3rd) & Immunity to Paralysis and Sleep", "name" => "Breath Effect (3rd) & Immunities" },
      { "level" => 11, "stat" => "specAbil", "value" => "Breath Weapon (6d6) & Invocation (Greater)", "name" => "Breath Weapon (6d6) & Greater Invocation" },
      { "level" => 12, "stat" => "specAbil", "value" => "Damage Reduction 4/magic & Breath Effect (4th)", "name" => "DR 4/magic & Breath Effect (4th)" },
      { "level" => 13, "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Breath Weapon (7d6) & Scales (+4 Natural Armor)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Breath Weapon (8d6) & Breath Effect (5th)", "name" => "Breath Weapon (8d6) & Breath Effect (5th)" },
      { "level" => 16, "stat" => "specAbil", "value" => "Damage Reduction 6/magic & Invocation (Dark)", "name" => "DR 6/magic & Dark Invocation" },
      { "level" => 17, "stat" => "specAbil", "value" => "Breath Weapon (9d6)", "name" => "Breath Weapon (9d6)" },
      { "level" => 18, "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Scales (+5 Natural Armor) & Breath Effect (6th)" },
      { "level" => 19, "stat" => "specAbil", "value" => "Damage Reduction 8/magic", "name" => "Damage Reduction 8/magic" },
      { "level" => 20, "stat" => "specAbil", "value" => "Breath Effect (7th — Fivefold Breath of Tiamat)", "name" => "Breath Effect (7th)" }
    ]
  },
  {
    name: "Diamond Dragon",
    key: "diamond_dragon",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      autohypnosis concentration craft intimidate knowledge_arcana
      knowledge_psionics profession psicraft speak_language
    ],
    prerequisites: "Concentration 8 ranks, Knowledge (arcana) 4 ranks, Knowledge (psionics) 4 ranks, Speak Draconic, ability to manifest 3rd-level psionic powers",
    description: "Crystalline dragon-psion (7/10 manifesting progression) who shapes translucent psionic dragon claws, tail, wings, and a force/energy breath weapon using power points.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Channel Dragon (1st — Claws & Bite) & Dragon Tail (+2 Balance/Jump/Swim)", "name" => "Channel Dragon (Claws & Bite)" },
      { "level" => 2,  "stat" => "natural_armor", "type" => "untyped", "value" => 2, "name" => "Dragon Scales (+2 Natural Armor)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Channel Dragon (2nd — Dragon Wings)", "name" => "Channel Dragon (Wings)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Diamond Mind (+4 saves vs mind-affecting & immunity to paralysis/sleep)", "name" => "Diamond Mind" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Channel Dragon (3rd — Crystalline Breath Weapon)", "name" => "Channel Dragon (Breath Weapon)" },
      { "level" => 6,  "stat" => "natural_armor", "type" => "untyped", "value" => 2, "name" => "Dragon Scales (+4 Natural Armor)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Channel Dragon (4th — Blindsense 60 ft. & Frightful Presence)", "name" => "Channel Dragon (Blindsense & Frightful Presence)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Channel Dragon (5th — Dragon Apotheosis)", "name" => "Channel Dragon (Apotheosis)" },
      { "level" => 10, "stat" => "natural_armor", "type" => "untyped", "value" => 2, "name" => "Dragon Apotheosis (Dragon Type, +6 Natural Armor, DR 10/magic)" }
    ]
  },
  {
    name: "Dragon Descendant",
    key: "dragon_descendant",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb concentration craft diplomacy escape_artist hide jump
      knowledge_arcana knowledge_religion listen move_silently perform
      profession sense_motive speak_language spot swim tumble
    ],
    prerequisites: "Any lawful alignment, BAB +4, Knowledge (arcana) 4 ranks, Speak Draconic, Improved Unarmed Strike, Flurry of Blows class feature",
    description: "Draconic martial artist who channels ancestral dragon spirits (Copper, Gold, Silver, Brass, Bronze) to gain dragon unarmed strikes, ki powers, wings, and breath weapons.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Monk Abilities Stack & Ancestor's Whispers (+2 Knowledge/Sense Motive)", "name" => "Monk Stack & Ancestor's Whispers" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Dragon Spirit (1st Ancestor — Copper/Brass Aspect)", "name" => "Dragon Spirit (1st)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Ki Strike (Magic & Draconic)", "name" => "Ki Strike (Draconic)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Dragon Spirit (2nd Ancestor)", "name" => "Dragon Spirit (2nd)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Dragon Spirit (3rd Ancestor) & Draconic Wings", "name" => "Dragon Spirit (3rd) & Wings" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Dragon Spirit (4th Ancestor)", "name" => "Dragon Spirit (4th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Dragon Spirit (5th Ancestor — Gold Dragon Breath & Apotheosis)", "name" => "Dragon Spirit (5th — Gold Dragon)" }
    ]
  },
  {
    name: "Dragon Lord",
    key: "dragon_lord",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb craft diplomacy handle_animal intimidate jump knowledge_arcana ride speak_language swim
    ],
    prerequisites: "BAB +6, Intimidate 9 ranks, Knowledge (arcana) 2 ranks, Speak Draconic, Dragontouched (or dragonblood subtype)",
    description: "Imperious draconic warlord with full BAB and d10 Hit Dice who projects powerful Draconic Auras, shatters enemy morale with Draconic Presence, and commands fearsome obedience.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Draconic Aura +1 (stacking) & Intimidating Presence (demoralize as move action)", "name" => "Draconic Aura +1 & Intimidating Presence" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Bonus Draconic Feat (2nd)", "name" => "Bonus Draconic Feat (2nd)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Draconic Aura +2 & Command the Weak (Suggestion 1/day)", "name" => "Draconic Aura +2 & Command the Weak" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Draconic Aura +3 & Frightful Presence", "name" => "Draconic Aura +3 & Frightful Presence" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Bonus Draconic Feat (6th)", "name" => "Bonus Draconic Feat (6th)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Draconic Aura +4 & Aura of Energy Resistance", "name" => "Draconic Aura +4" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Draconic Aura +5 & Dominate Dragonblood (1/day)", "name" => "Draconic Aura +5" },
      { "level" => 10, "stat" => "specAbil", "value" => "Reckless Aura (project two draconic auras simultaneously) & Bonus Draconic Feat", "name" => "Reckless Aura (Dual Draconic Auras)" }
    ]
  },
  {
    name: "Hand of the Winged Masters",
    key: "hand_of_the_winged_masters",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb craft disable_device disguise escape_artist
      hide jump knowledge_arcana listen move_silently open_lock search
      sense_motive sleight_of_hand speak_language spot swim tumble use_magic_device
    ],
    prerequisites: "Hide 8 ranks, Knowledge (arcana) 4 ranks, Move Silently 8 ranks, Speak Draconic, Dragontouched (or dragonblood subtype), Sneak Attack +2d6",
    description: "Draconic shadow-operative who infuses Sneak Attacks with elemental breath energy, gains bonus Draconic Feats, glides on shadow-wings, and sees in darkness.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Bonus Draconic Feat (1st) & Dragon's Breath Strike (convert sneak attack dice to fire/cold/acid/electricity)", "name" => "Bonus Draconic Feat & Breath Strike" },
      { "level" => 2,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6 & Darkvision 60 ft." },
      { "level" => 4,  "stat" => "specAbil", "value" => "Bonus Draconic Feat (4th) & Blindsense 30 ft.", "name" => "Bonus Draconic Feat & Blindsense" },
      { "level" => 5,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Bonus Draconic Feat (7th) & Dragon Wings (Fly at land speed)", "name" => "Bonus Draconic Feat & Dragon Wings" },
      { "level" => 8,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" },
      { "level" => 10, "stat" => "specAbil", "value" => "Bonus Draconic Feat (10th) & Frightful Sneak Attack", "name" => "Bonus Draconic Feat & Frightful Sneak Attack" }
    ]
  },
  {
    name: "Swift Wing",
    key: "swift_wing",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb concentration craft diplomacy handle_animal heal jump
      knowledge_arcana knowledge_nature knowledge_religion listen
      profession ride speak_language spellcraft spot survival swim
    ],
    prerequisites: "BAB +4, Knowledge (arcana) 4 ranks, Speak Draconic, Dragontouched (or dragonblood subtype), ability to cast 2nd-level divine spells",
    description: "Sky-soaring draconic priest (7/10 divine spellcasting) who grows permanent dragon wings, gains aerial maneuverability and flyby casting, and breathes divine elemental energy.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Draconic Wings (Fly at land speed, average)", "name" => "Draconic Wings" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Breath Weapon (1/day, 3d6) & Flyby Attack (Bonus Feat)", "name" => "Breath Weapon (3d6) & Flyby Attack" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Improved Flight (+10 ft. fly speed & good maneuverability)", "name" => "Improved Flight (+10 ft.)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Breath Weapon (2/day, 5d6)", "name" => "Breath Weapon (5d6)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Aerial Reflexes (+2 dodge AC while flying & Evasion while airborne)", "name" => "Aerial Reflexes" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Breath Weapon (3/day, 7d6)", "name" => "Breath Weapon (7d6)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Master of the Skies (+20 ft. fly speed, perfect maneuverability, Dragon Type)", "name" => "Master of the Skies" }
    ]
  },
  {
    name: "Wyrm Wizard",
    key: "wyrm_wizard",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      appraise concentration craft decipher_script knowledge_arcana
      knowledge_history knowledge_nature knowledge_planes knowledge_religion
      profession speak_language spellcraft
    ],
    prerequisites: "Knowledge (arcana) 10 ranks, Spellcraft 10 ranks, Speak Draconic, any metamagic feat, ability to prepare and cast 4th-level arcane spells",
    description: "Draconic lore-archmage (7/10 arcane spellcasting) who adds spells from ANY class list (including cleric and druid spells) into their spellbook via Spell Research and casts spontaneously from their spellbook.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Draconic Lore (+2 Knowledge [arcana]/Spellcraft) & Spell Research (learn 1 spell from any class list)", "name" => "Draconic Lore & Spell Research (1st)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Familiar Transformation (grant familiar dragonblood traits)", "name" => "Familiar Transformation" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Spell Research (2nd cross-class spell)", "name" => "Spell Research (2nd)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Spontaneous Spellbook Casting (1/day, sacrifice prepared spell to cast any spell in spellbook)", "name" => "Spontaneous Spellbook Casting (1/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Spell Research (3rd cross-class spell)", "name" => "Spell Research (3rd)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Bonus Draconic or Metamagic Feat", "name" => "Bonus Feat (6th)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Spell Research (4th cross-class spell)", "name" => "Spell Research (4th)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Spontaneous Spellbook Casting (2/day)", "name" => "Spontaneous Spellbook Casting (2/day)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Spell Research (5th cross-class spell)", "name" => "Spell Research (5th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Break Limits (raise spell damage die cap by +2 levels)", "name" => "Break Limits" }
    ]
  }
]

CharacterClassSeeder.seed_book("Dragon Magic", dragon_magic_classes)
