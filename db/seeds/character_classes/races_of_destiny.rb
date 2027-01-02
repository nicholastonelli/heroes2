# db/seeds/character_classes/races_of_destiny.rb
races_of_destiny_classes = [
  {
    name: "Chameleon",
    key: "chameleon",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      appraise balance bluff climb concentration craft decipher_script diplomacy
      disable_device disguise escape_artist forgery gather_information handle_animal
      heal hide intimidate jump knowledge_arcana knowledge_architecture
      knowledge_dungeoneering knowledge_geography knowledge_history
      knowledge_local knowledge_nature knowledge_nobility knowledge_religion
      knowledge_planes listen move_silently open_lock perform profession ride
      search sense_motive sleight_of_hand speak_language spellcraft spot
      survival swim tumble use_magic_device use_rope
    ],
    prerequisites: "Human or Doppelganger, Bluff 8 ranks, Disguise 8 ranks, Sense Motive 4 ranks, Spellcraft 4 ranks, Able Learner",
    description: "Ultimate shapeshifting jack-of-all-trades who switches daily between Arcane, Divine, Combat, Stealth, and Wild Focuses—casting up to 6th-level arcane and divine spells simultaneously with Double Aptitude and swapping a Floating Bonus Feat every day.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Aptitude Focus (1/day — Arcane, Combat, Divine, Stealth, or Wild Focus)", "name" => "Aptitude Focus (1/day)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Bonus Feat (Floating — swap daily)", "name" => "Bonus Feat (Floating)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Mimic Class Feature (1/day — Evasion, Rage, Smite, Sneak Attack, or Turn Undead)", "name" => "Mimic Class Feature (1/day)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Ability Boon (+2 to any chosen ability score, changeable daily)", "name" => "Ability Boon (+2)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Aptitude Focus (2/day)", "name" => "Aptitude Focus (2/day)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Mimic Class Feature (2/day)", "name" => "Mimic Class Feature (2/day)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Double Aptitude (maintain two Aptitude Focuses simultaneously) & Ability Boon (+4)", "name" => "Double Aptitude & Ability Boon (+4)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Rapid Refocus (switch Aptitude Focus in 10 minutes)", "name" => "Rapid Refocus" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Mimic Class Feature (3/day)", "name" => "Mimic Class Feature (3/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Aptitude Focus (3/day) & Ability Boon (+6)", "name" => "Aptitude Focus (3/day) & Ability Boon (+6)" }
    ]
  },
  {
    name: "Loredelver",
    key: "loredelver",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance climb concentration craft decipher_script disable_device
      escape_artist gather_information hide jump knowledge_arcana
      knowledge_architecture knowledge_dungeoneering knowledge_geography
      knowledge_history knowledge_local knowledge_nature knowledge_nobility
      knowledge_religion knowledge_planes listen move_silently open_lock
      profession search sense_motive speak_language spellcraft spot swim tumble use_magic_device
    ],
    prerequisites: "Illumian, Decipher Script 4 ranks, Search 4 ranks, any two Knowledge skills at 8 ranks each, ability to cast 2nd-level arcane spells",
    description: "Illumian tomb-raider and rune-scholar (8/10 arcane spellcasting) who discovers ancient lore, disarms magical traps, and unlocks extra Power Sigil combinations.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Lore, Trapfinding, & Trap Sense +1", "name" => "Lore, Trapfinding & Trap Sense +1" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Ancient Secrets (+2 Knowledge/Decipher Script/Search) & Glyph Sense", "name" => "Ancient Secrets & Glyph Sense" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Bonus Sigil / Enhanced Power Sigils (+1 sigil bonus)", "name" => "Enhanced Power Sigils" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Bypass Ward (pass magical glyphs/symbols without triggering) & Trap Sense +2", "name" => "Bypass Ward & Trap Sense +2" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Identify (at will)", "name" => "Identify (at will)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Trap Sense +3 & True Lore (Legend Lore 1/day)", "name" => "Trap Sense +3 & True Lore" },
      { "level" => 10, "stat" => "specAbil", "value" => "Master of Words (activate third Illumian Power Sigil)", "name" => "Master of Words" }
    ]
  },
  {
    name: "Menacing Brute",
    key: "menacing_brute",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff climb intimidate jump listen sense_motive spot swim
    ],
    prerequisites: "Half-Orc or Orc, BAB +5, Intimidate 8 ranks, Improved Unarmed Strike, Power Attack",
    description: "Terrifying street enforcer with full BAB and d10 Hit Dice who intimidates opponents mid-combat as a move/swift action, shakes nearby enemies, and bullies foes into surrender.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Intimidating Strike (+2 Intimidate & demoralize as move action)", "name" => "Intimidating Strike" },
      { "level" => 2, "stat" => "specAbil", "value" => "Menacing Aura (-2 morale attack/saves to adjacent foes)", "name" => "Menacing Aura" },
      { "level" => 3, "stat" => "specAbil", "value" => "Overbearing Bully (+4 Bull Rush/Intimidate)", "name" => "Overbearing Bully" },
      { "level" => 4, "stat" => "specAbil", "value" => "Frightful Presence (demoralize all foes within 30 ft.)", "name" => "Frightful Presence" },
      { "level" => 5, "stat" => "specAbil", "value" => "Merciless Beatdown (+2d6 damage vs shaken/frightened/panicked foes)", "name" => "Merciless Beatdown" }
    ]
  },
  {
    name: "Outcast Champion",
    key: "outcast_champion",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      bluff climb diplomacy gather_information intimidate jump
      knowledge_local listen sense_motive spot survival
    ],
    prerequisites: "Half-Elf or Half-Orc, BAB +5, Diplomacy 4 ranks, Intimidate 4 ranks, Sense Motive 4 ranks, Iron Will",
    description: "Inspiring half-blooded protector with full BAB and d10 Hit Dice who shields outcast allies with Avenging Strike, Aura of Confidence, and Desperate Fury.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Avenging Strike (+Cha attack/damage vs foe who injured an ally)", "name" => "Avenging Strike" },
      { "level" => 2, "stat" => "specAbil", "value" => "Aura of Confidence (+2 morale saves vs fear/compulsion to allies within 30 ft.)", "name" => "Aura of Confidence" },
      { "level" => 3, "stat" => "specAbil", "value" => "Rally the Outcasts (+2 morale attack/damage to allies)", "name" => "Rally the Outcasts" },
      { "level" => 4, "stat" => "specAbil", "value" => "Desperate Fury (gain extra attack when reduced below half HP)", "name" => "Desperate Fury" },
      { "level" => 5, "stat" => "specAbil", "value" => "Champion's Stand (allies within 10 ft. cannot be reduced below 1 HP 1/day)", "name" => "Champion's Stand" }
    ]
  },
  {
    name: "Scar Enforcer",
    key: "scar_enforcer",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      bluff climb concentration disguise gather_information hide intimidate
      jump knowledge_local listen move_silently search sense_motive spot survival
    ],
    prerequisites: "Half-Elf, BAB +4, Gather Information 4 ranks, Hide 4 ranks, Intimidate 4 ranks, Move Silently 4 ranks, Track, Favored Enemy (elves or humans)",
    description: "Bitter half-elven guerrilla (5/10 ranger/arcane spellcasting) who hunts pure-blooded elves and humans with Favored Enemy, Sneak Attack, and ruthless ambush tactics.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Favored Enemy (Elves & Humans) +2 & Scar of Shame (+2 Intimidate)", "name" => "Favored Enemy +2 & Scar of Shame" },
      { "level" => 2,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Swift Tracker & Urban Camouflage", "name" => "Swift Tracker & Urban Camouflage" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Favored Enemy (Elves & Humans) +4", "name" => "Favored Enemy +4" },
      { "level" => 6,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Hide in Plain Sight (Urban)", "name" => "Hide in Plain Sight (Urban)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Favored Enemy (Elves & Humans) +6", "name" => "Favored Enemy +6" },
      { "level" => 10, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6 & Ruthless Strike" }
    ]
  },
  {
    name: "Shadow Sentinel",
    key: "shadow_sentinel",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      balance climb concentration craft hide intimidate jump
      knowledge_arcana knowledge_planes listen move_silently spot
    ],
    prerequisites: "Illumian, BAB +5, Hide 4 ranks, Move Silently 4 ranks, Combat Expertise, Improved Initiative",
    description: "Illumian shadow-warder with full BAB and d10 Hit Dice who accumulates Shadow Points to forge Shadowsharp blades, phase into shadow, and unleash Umbral Strikes.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Shadow Point Pool & Shadowsharp (weapon bypasses DR/magic and strikes incorporeal)", "name" => "Shadow Points & Shadowsharp" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Darkvision 60 ft. & Umbral Strike (+2d6 shadow damage)", "name" => "Darkvision & Umbral Strike (+2d6)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Shadow Armor (+2/+4 deflection AC)", "name" => "Shadow Armor" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Shadow Stride (Dimension Door between shadows)", "name" => "Shadow Stride" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Umbral Strike (+4d6 shadow damage) & See in Darkness", "name" => "Umbral Strike (+4d6) & See in Darkness" },
      { "level" => 10, "stat" => "specAbil", "value" => "Shadow Form (incorporeal form as swift action)", "name" => "Shadow Form" }
    ]
  },
  {
    name: "Urban Soul",
    key: "urban_soul",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb diplomacy disable_device disguise
      escape_artist gather_information hide intimidate jump knowledge_local
      listen move_silently open_lock perform profession search sense_motive
      sleight_of_hand spot swim tumble use_rope
    ],
    prerequisites: "Human, Half-Elf, Half-Orc, or Illumian, Gather Information 8 ranks, Knowledge (local) 8 ranks, Urban Tracking",
    description: "Mystic avatar of the living city who draws strength from urban crowds, teleports instantaneously between city alleys (Citywalk), hears the city's whispers, and becomes immortal within city walls.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "City Sustenance (no food/water needed in cities) & Urban Intuition (+2 Gather Info/Knowledge [local]/Sense Motive)", "name" => "City Sustenance & Urban Intuition" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Meld into City (Meld into Stone/Brick at will)", "name" => "Meld into City" },
      { "level" => 3,  "stat" => "specAbil", "value" => "See the City (Darkvision 60 ft. & Clairaudience/Clairvoyance in city)", "name" => "See the City" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Citywalk (1/day, Dimension Door anywhere within city)", "name" => "Citywalk (1/day)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Mob Defense (+4 dodge AC when surrounded by crowds/buildings)", "name" => "Mob Defense" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Citywalk (2/day) & Hear the City (Commune with City 1/day)", "name" => "Citywalk (2/day) & Hear the City" },
      { "level" => 9,  "stat" => "specAbil", "value" => "City's Vitality (Fast Healing 2 while inside a city)", "name" => "City's Vitality (Fast Healing 2)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Citywalk (3/day, Teleport) & Urban Apotheosis (Outsider type, native)", "name" => "Citywalk (3/day) & Urban Apotheosis" }
    ]
  }
]

CharacterClassSeeder.seed_book("Races of Destiny", races_of_destiny_classes)
