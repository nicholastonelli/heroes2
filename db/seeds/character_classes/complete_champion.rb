# db/seeds/character_classes/complete_champion.rb
complete_champion_classes = [
  {
    name: "Fist of the Forest",
    key: "fist_of_the_forest",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb handle_animal hide jump knowledge_nature listen move_silently spot survival swim
    ],
    prerequisites: "BAB +4, Handle Animal 4 ranks, Survival 4 ranks, Great Fortitude, Improved Unarmed Strike, Power Attack, must have lived in the wilderness and forsworn manufactured dwellings",
    description: "Feral nature-brawler who adds Constitution to AC while unarmored, enters Feral Trance (+4 Dex, extra bite attack), boosts unarmed strike damage up to 1d10, and gains Scent.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "AC Bonus (+Con when unarmored), Fast Movement +10 ft., Feral Trance (1/day), Primal Living, & Unarmed Damage (1d8)", "name" => "AC Bonus (+Con), Feral Trance & Unarmed 1d8" },
      { "level" => 2, "stat" => "specAbil", "value" => "Uncanny Dodge & Untamed Strike (unarmed strikes count as magic)", "name" => "Uncanny Dodge & Untamed Strike" },
      { "level" => 3, "stat" => "specAbil", "value" => "Feral Trance (2/day), Scent, & Unarmed Damage (1d10)", "name" => "Feral Trance (2/day), Scent & Unarmed 1d10" }
    ]
  },
  {
    name: "Forest Reeve",
    key: "forest_reeve",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb concentration craft handle_animal heal hide jump
      knowledge_geography knowledge_nature listen move_silently ride search spot survival swim
    ],
    prerequisites: "Any neutral alignment (NG, LN, N, CN, NE), BAB +5, Handle Animal 4 ranks, Knowledge (nature) 8 ranks, Survival 8 ranks, Alertness, Endurance, Track, Wild Empathy, Woodland Stride",
    description: "Sylvan warden (2/5 ranger/druid spellcasting) who patrols deep forests with increased land speed, wild empathy boosts, woodland stealth, and Tree Stride.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Woodland Stride, Trackless Step, & Wild Empathy +2", "name" => "Trackless Step & Wild Empathy +2" },
      { "level" => 2, "stat" => "speed", "type" => "enhancement", "value" => 10, "name" => "Fast Movement +10 ft. & Forest Sense (+4 Hide/Listen/Move Silently/Spot)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Snare (at will) & Wild Empathy +4", "name" => "Snare & Wild Empathy +4" },
      { "level" => 4, "stat" => "specAbil", "value" => "Swift Tracker & Pass Without Trace (at will)", "name" => "Swift Tracker & Pass Without Trace" },
      { "level" => 5, "stat" => "specAbil", "value" => "Tree Stride (1/day) & Wild Empathy +6", "name" => "Tree Stride & Wild Empathy +6" }
    ]
  },
  {
    name: "Holt Warden",
    key: "holt_warden",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft diplomacy handle_animal heal knowledge_geography
      knowledge_nature listen profession spellcraft spot survival swim
    ],
    prerequisites: "Any neutral alignment (NG, LN, N, CN, NE), Knowledge (nature) 9 ranks, Survival 5 ranks, ability to cast 2nd-level divine spells",
    description: "Primal grove-priest (10/10 divine spellcasting) who gains the Plant domain, extra Plant domain spell slots at every spell level, Rebuke Plants, and Tree Stride.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Nature's Blessing (+2 Knowledge [nature]/Survival) & Plant Domain", "name" => "Nature's Blessing & Plant Domain" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Bonus Plant Domain Spell Slot (each spell level)", "name" => "Bonus Plant Domain Slots" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Rebuke Plants (3 + Cha/day)", "name" => "Rebuke Plants" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Plant Affinity (+2 saves vs plant effects & woodland camouflage)", "name" => "Plant Affinity" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Speak with Plants (at will)", "name" => "Speak with Plants" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Tree Stride (1/day)", "name" => "Tree Stride" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Animate Plants (1/day)", "name" => "Animate Plants" },
      { "level" => 10, "stat" => "specAbil", "value" => "One with the Land (Tremorsense 60 ft. & Plant immunity to mind-affecting/poison/polymorph)", "name" => "One with the Land" }
    ]
  },
  {
    name: "Mythic Exemplar",
    key: "mythic_exemplar",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      appraise balance bluff climb concentration craft decipher_script diplomacy
      disable_device disguise escape_artist gather_information handle_animal heal
      hide intimidate jump knowledge_arcana knowledge_history knowledge_local
      knowledge_nature knowledge_nobility knowledge_religion knowledge_planes
      listen move_silently open_lock perform profession ride search sense_motive
      sleight_of_hand spellcraft spot survival swim tumble use_magic_device use_rope
    ],
    prerequisites: "BAB +4 (or ability to cast 2nd-level spells), any two skills at 7 ranks each, Knowledge (history) 3 ranks",
    description: "Heir to legendary ancient heroes (5/10 arcane or divine spellcasting) who channels a Primary Paragon's legacy (such as Dardallion, Imdastri, Ktolemagne, Orsos, Reikhardt, or Sunyartra) alongside secondary paragon gifts.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Primary Paragon Gift (1st) & Secondary Paragon (1st)", "name" => "Primary Paragon (1st) & Secondary Paragon" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Bonus Feat (Paragon Legacy)", "name" => "Bonus Feat (2nd)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Primary Paragon Gift (2nd)", "name" => "Primary Paragon (2nd)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Secondary Paragon (2nd)", "name" => "Secondary Paragon (2nd)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Primary Paragon Gift (3rd)", "name" => "Primary Paragon (3rd)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Bonus Feat (Paragon Legacy)", "name" => "Bonus Feat (6th)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Primary Paragon Gift (4th)", "name" => "Primary Paragon (4th)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Secondary Paragon (3rd)", "name" => "Secondary Paragon (3rd)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Primary Paragon Gift (5th)", "name" => "Primary Paragon (5th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Paragon's Apotheosis (Supreme Legacy)", "name" => "Paragon's Apotheosis" }
    ]
  },
  {
    name: "Ordained Champion",
    key: "ordained_champion",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy intimidate knowledge_religion sense_motive spellcraft
    ],
    prerequisites: "Knowledge (religion) 7 ranks, Weapon Focus (deity's favored weapon), War domain, ability to cast 3rd-level divine spells",
    description: "War-priest crusader (3/5 divine spellcasting) with full BAB who converts domain powers into bonus fighter feats, channels spells into melee weapons, and burns Turn Undead for Smite and War Domain spells.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Continued Advancement, Combat Feats (trade domain powers), & Modified Spontaneous Casting (War Domain)", "name" => "Combat Feats & Spontaneous War Spells" },
      { "level" => 2, "stat" => "specAbil", "value" => "Diehard (Bonus Feat) & Smite (expend Turn Undead attempt)", "name" => "Diehard & Smite" },
      { "level" => 3, "stat" => "specAbil", "value" => "Channel Spell (move action to imbue melee weapon with spell)", "name" => "Channel Spell" },
      { "level" => 4, "stat" => "specAbil", "value" => "Divine Bulwark (sacrifice spell slot for DR/chaotic or lawful) & Fist of the Gods (+1/+2/+3/+4 weapon enhancement)", "name" => "Divine Bulwark & Fist of the Gods" },
      { "level" => 5, "stat" => "specAbil", "value" => "Holy Warrior (use Wisdom instead of Strength for attack and damage with deity's favored weapon)", "name" => "Holy Warrior (Wis to Attack/Damage)" }
    ]
  },
  {
    name: "Paragnostic Apostle",
    key: "paragnostic_apostle",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      appraise concentration craft decipher_script diplomacy gather_information
      knowledge_arcana knowledge_architecture knowledge_dungeoneering
      knowledge_geography knowledge_history knowledge_local knowledge_nature
      knowledge_nobility knowledge_religion knowledge_planes profession
      search speak_language spellcraft
    ],
    prerequisites: "Any two Knowledge skills at 8 ranks each, ability to cast 3rd-level arcane or divine spells, member of the Paragnostic Assembly",
    description: "Scholar-priest of the Paragnostic Assembly (5/5 arcane or divine spellcasting) who unlocks Esoteric Lore abilities (such as Spatial Awareness, Mind Over Matter, See Through the Veil, and Piercing Mind).",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Knowledge Is Power (1st Esoteric Lore) & Lore", "name" => "Knowledge Is Power (1st) & Lore" },
      { "level" => 2, "stat" => "specAbil", "value" => "Knowledge Is Power (2nd Esoteric Lore)", "name" => "Knowledge Is Power (2nd)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Knowledge Is Power (3rd Esoteric Lore)", "name" => "Knowledge Is Power (3rd)" },
      { "level" => 4, "stat" => "specAbil", "value" => "Knowledge Is Power (4th Esoteric Lore)", "name" => "Knowledge Is Power (4th)" },
      { "level" => 5, "stat" => "specAbil", "value" => "Knowledge Is Power (5th Esoteric Lore)", "name" => "Knowledge Is Power (5th)" }
    ]
  },
  {
    name: "Paragnostic Initiate",
    key: "paragnostic_initiate",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance climb concentration craft decipher_script diplomacy
      disable_device disguise escape_artist gather_information handle_animal
      heal hide intimidate jump knowledge_arcana knowledge_architecture
      knowledge_dungeoneering knowledge_geography knowledge_history
      knowledge_local knowledge_nature knowledge_nobility knowledge_religion
      knowledge_planes listen move_silently open_lock perform profession ride
      search sense_motive sleight_of_hand speak_language spellcraft spot
      survival swim tumble use_magic_device use_rope
    ],
    prerequisites: "Any two Knowledge skills at 5 ranks each, Skill Focus (any Knowledge skill), member of the Paragnostic Assembly",
    description: "Field researcher and polymath of the Paragnostic Assembly (2/5 spellcasting) who applies Knowledge checks to combat tactics, trapfinding, and teamwork.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Lore & Tactical Insight (1st Esoteric Technique)", "name" => "Lore & Tactical Insight (1st)" },
      { "level" => 2, "stat" => "specAbil", "value" => "Tactical Insight (2nd Esoteric Technique)", "name" => "Tactical Insight (2nd)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Scholar's Eye (+2 Search/Spot & find traps as rogue)", "name" => "Scholar's Eye" },
      { "level" => 4, "stat" => "specAbil", "value" => "Tactical Insight (3rd Esoteric Technique)", "name" => "Tactical Insight (3rd)" },
      { "level" => 5, "stat" => "specAbil", "value" => "Master of Lore (take 10 on all Knowledge checks)", "name" => "Master of Lore" }
    ]
  },
  {
    name: "Sanctified One",
    key: "sanctified_one",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal intimidate knowledge_religion sense_motive spellcraft
    ],
    prerequisites: "Alignment matching deity, BAB +5, Knowledge (religion) 8 ranks, ability to cast 2nd-level divine spells",
    description: "Chosen zealot of a specific deity (1/5 spellcasting) with full BAB who channels three unique Patron Boons (such as Kord's Strength, Pelor's Radiant Fire, or Wee Jas's Deathly Touch).",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Blessing of the Deity (1st Patron Boon)", "name" => "Blessing of the Deity (1st)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Blessing of the Deity (2nd Patron Boon)", "name" => "Blessing of the Deity (2nd)" },
      { "level" => 5, "stat" => "specAbil", "value" => "Blessing of the Deity (3rd Patron Boon)", "name" => "Blessing of the Deity (3rd)" }
    ]
  },
  {
    name: "Shadowstriker",
    key: "shadowstriker",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      balance bluff climb disable_device disguise escape_artist hide jump
      knowledge_religion listen move_silently open_lock search sense_motive spot tumble
    ],
    prerequisites: "Any non-evil alignment, Hide 8 ranks, Move Silently 8 ranks, Knowledge (religion) 4 ranks, Dodge, Mobility, Sneak Attack +2d6",
    description: "Temple shadow-operative who blends rogue stealth with divine blessings, fading into darkness, bypassing undead/construct crit immunities, and striking with Holy Sneak Attack.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Sacred Stealth (+2 Hide/Move Silently in dim light) & Fade Away (1/day)", "name" => "Sacred Stealth & Fade Away" },
      { "level" => 2, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 3, "stat" => "specAbil", "value" => "Ghost Strike (sneak attack undead and constructs)", "name" => "Ghost Strike" },
      { "level" => 4, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6 & Shadow Step (Dimension Door 30 ft.)" },
      { "level" => 5, "stat" => "specAbil", "value" => "Radiant Strike (sneak attack deals sacred damage & blinds evil foes)", "name" => "Radiant Strike" }
    ]
  },
  {
    name: "Squire of Legend",
    key: "squire_of_legend",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      bluff climb concentration craft diplomacy gather_information handle_animal
      heal intimidate jump knowledge_history knowledge_local knowledge_nobility
      knowledge_religion listen perform profession ride sense_motive spot swim
    ],
    prerequisites: "BAB +3 (or 1st-level spells), Diplomacy 4 ranks, Knowledge (history) 2 ranks, Sense Motive 4 ranks, any one teamwork benefit",
    description: "Inspiring battle-companion (2/3 arcane or divine spellcasting) who channels Paragon Bonds to grant allies immediate extra actions, rerolls, and shared saving throws.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Paragon Bond (1st) & Lending Hand (aid another grants +4 bonus as swift action)", "name" => "Paragon Bond (1st) & Lending Hand" },
      { "level" => 2, "stat" => "specAbil", "value" => "Paragon Bond (2nd) & Shared Fortune (ally rerolls failed save 1/day)", "name" => "Paragon Bond (2nd) & Shared Fortune" },
      { "level" => 3, "stat" => "specAbil", "value" => "Paragon Bond (3rd) & Heroic Sacrifice (grant extra move or standard action to ally 1/day)", "name" => "Paragon Bond (3rd) & Heroic Sacrifice" }
    ]
  }
]

CharacterClassSeeder.seed_book("Complete Champion", complete_champion_classes)
