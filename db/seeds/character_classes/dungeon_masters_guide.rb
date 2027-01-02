# db/seeds/character_classes/dungeon_masters_guide.rb
dmg_classes = [
  {
    name: "Arcane Archer",
    key: "arcane_archer",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[craft hide listen move_silently ride spot survival use_rope],
    prerequisites: "Elf or Half-Elf, BAB +6, Point Blank Shot, Precise Shot, Weapon Focus (longbow or shortbow), ability to cast 1st-level arcane spells",
    description: "Elven bowmaster who infuses arrows with arcane enhancement bonuses and spell effects.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Enhance Arrow +1", "name" => "Enhance Arrow +1" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Imbue Arrow", "name" => "Imbue Arrow" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Enhance Arrow +2", "name" => "Enhance Arrow +2" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Seeker Arrow (1/day)", "name" => "Seeker Arrow" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Enhance Arrow +3", "name" => "Enhance Arrow +3" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Phase Arrow (1/day)", "name" => "Phase Arrow" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Enhance Arrow +4", "name" => "Enhance Arrow +4" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Hail of Arrows (1/day)", "name" => "Hail of Arrows" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Enhance Arrow +5", "name" => "Enhance Arrow +5" },
      { "level" => 10, "stat" => "specAbil", "value" => "Arrow of Death (1/day)", "name" => "Arrow of Death" }
    ]
  },
  {
    name: "Arcane Trickster",
    key: "arcane_trickster",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      appraise balance bluff climb concentration craft decipher_script diplomacy
      disable_device disguise escape_artist gather_information hide jump
      knowledge_arcana knowledge_local listen move_silently open_lock profession
      sense_motive sleight_of_hand spellcraft spot swim tumble use_rope
    ],
    prerequisites: "Nonlawful, Decipher Script 7 ranks, Disable Device 7 ranks, Escape Artist 7 ranks, Knowledge (arcana) 4 ranks, Mage Hand + 3rd-level arcane spell, Sneak Attack +2d6",
    description: "Spellcasting thief who combines full arcane spell progression with Sneak Attack and Ranged Legerdemain.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Ranged Legerdemain (1/day)", "name" => "Ranged Legerdemain (1/day)" },
      { "level" => 2,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Impromptu Sneak Attack (1/day)", "name" => "Impromptu Sneak Attack (1/day)" },
      { "level" => 4,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Ranged Legerdemain (2/day)", "name" => "Ranged Legerdemain (2/day)" },
      { "level" => 6,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Impromptu Sneak Attack (2/day)", "name" => "Impromptu Sneak Attack (2/day)" },
      { "level" => 8,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +4d6" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Ranged Legerdemain (3/day)", "name" => "Ranged Legerdemain (3/day)" },
      { "level" => 10, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +5d6" }
    ]
  },
  {
    name: "Archmage",
    key: "archmage",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[concentration craft knowledge_arcana knowledge_planes profession search spellcraft],
    prerequisites: "Knowledge (arcana) 15 ranks, Spellcraft 15 ranks, Skill Focus (Spellcraft), Spell Focus in two schools, ability to cast 7th-level arcane spells",
    description: "Master of arcane theory who trades high-level spell slots for High Arcana abilities (such as Mastery of Shaping, Arcane Reach, and Spell Power).",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "High Arcana (1st)", "name" => "High Arcana (1st)" },
      { "level" => 2, "stat" => "specAbil", "value" => "High Arcana (2nd)", "name" => "High Arcana (2nd)" },
      { "level" => 3, "stat" => "specAbil", "value" => "High Arcana (3rd)", "name" => "High Arcana (3rd)" },
      { "level" => 4, "stat" => "specAbil", "value" => "High Arcana (4th)", "name" => "High Arcana (4th)" },
      { "level" => 5, "stat" => "specAbil", "value" => "High Arcana (5th)", "name" => "High Arcana (5th)" }
    ]
  },
  {
    name: "Assassin",
    key: "assassin",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      balance bluff climb craft decipher_script diplomacy disable_device disguise
      escape_artist forgery gather_information hide intimidate jump listen
      move_silently open_lock search sense_motive sleight_of_hand spot swim tumble use_magic_device use_rope
    ],
    prerequisites: "Any evil alignment, Disguise 4 ranks, Hide 8 ranks, Move Silently 8 ranks, must kill someone for no other reason than to join the assassins",
    description: "Guild killer with Death Attack, poison mastery, Sneak Attack, Uncanny Dodge, Hide in Plain Sight, and arcane assassin spells.",
    features: [
      { "level" => 1,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 1,  "stat" => "specAbil", "value" => "Death Attack & Poison Use", "name" => "Death Attack & Poison Use" },
      { "level" => 2,  "stat" => "specAbil", "value" => "+1 Saves vs Poison / Uncanny Dodge", "name" => "Uncanny Dodge & +1 vs Poison" },
      { "level" => 3,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 4,  "stat" => "specAbil", "value" => "+2 Saves vs Poison", "name" => "+2 Saves vs Poison" },
      { "level" => 5,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Improved Uncanny Dodge", "name" => "Improved Uncanny Dodge" },
      { "level" => 6,  "stat" => "specAbil", "value" => "+3 Saves vs Poison", "name" => "+3 Saves vs Poison" },
      { "level" => 7,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +4d6" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Hide in Plain Sight & +4 vs Poison", "name" => "Hide in Plain Sight" },
      { "level" => 9,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +5d6" },
      { "level" => 10, "stat" => "specAbil", "value" => "+5 Saves vs Poison", "name" => "+5 Saves vs Poison" }
    ]
  },
  {
    name: "Blackguard",
    key: "blackguard",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[concentration craft diplomacy handle_animal heal intimidate knowledge_religion profession ride],
    prerequisites: "Any evil alignment, BAB +6, Hide 5 ranks, Knowledge (religion) 2 ranks, Cleave, Improved Sunder, Power Attack, peaceful contact with an evil outsider",
    description: "Fallen crusader and champion of evil with Dark Blessing (+Cha to saves), Smite Good, Aura of Despair, Command Undead, and a Fiendish Servant.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Aura of Evil / Detect Good / Poison Use", "name" => "Aura of Evil, Detect Good & Poison Use" },
      { "level" => 2,  "stat" => "divine_grace", "value" => 1, "name" => "Dark Blessing (+Cha to Saves)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Smite Good (1/day)", "name" => "Smite Good (1/day)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Command Undead / Aura of Despair (-2 enemy saves)", "name" => "Command Undead & Aura of Despair" },
      { "level" => 4,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Fiendish Servant & Smite Good (2/day)", "name" => "Fiendish Servant & Smite Good (2/day)" },
      { "level" => 7,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 10, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" },
      { "level" => 10, "stat" => "specAbil", "value" => "Smite Good (3/day)", "name" => "Smite Good (3/day)" }
    ]
  },
  {
    name: "Dragon Disciple",
    key: "dragon_disciple",
    category: "Prestige",
    hit_die: 12,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy escape_artist gather_information knowledge_arcana
      listen profession search speak_language spellcraft spot
    ],
    prerequisites: "Non-dragon, Knowledge (arcana) 8 ranks, Speak Draconic, ability to cast arcane spells without preparation",
    description: "Sorcerer or bard who awakens draconic heritage, gaining natural armor, claws/bite, breath weapon, wings, massive Strength/Con/Int/Cha boosts, and the Half-Dragon template at 10th level.",
    features: [
      { "level" => 1,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Natural Armor +1" },
      { "level" => 2,  "stat" => "strength", "type" => "untyped", "value" => 2, "name" => "Ability Boost (Str +2)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Claws and Bite", "name" => "Claws and Bite" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Breath Weapon (2d8)", "name" => "Breath Weapon (2d8)" },
      { "level" => 4,  "stat" => "strength", "type" => "untyped", "value" => 2, "name" => "Ability Boost (Str +2)" },
      { "level" => 4,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Natural Armor +2" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Blindsense 30 ft.", "name" => "Blindsense 30 ft." },
      { "level" => 6,  "stat" => "constitution", "type" => "untyped", "value" => 2, "name" => "Ability Boost (Con +2)" },
      { "level" => 7,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Natural Armor +3" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Breath Weapon (4d8)", "name" => "Breath Weapon (4d8)" },
      { "level" => 8,  "stat" => "intelligence", "type" => "untyped", "value" => 2, "name" => "Ability Boost (Int +2)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Dragon Wings (Fly at land speed, average)", "name" => "Wings" },
      { "level" => 10, "stat" => "strength", "type" => "untyped", "value" => 4, "name" => "Dragon Apotheosis (Str +4)" },
      { "level" => 10, "stat" => "charisma", "type" => "untyped", "value" => 2, "name" => "Dragon Apotheosis (Cha +2)" },
      { "level" => 10, "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Dragon Apotheosis (Natural Armor +4)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Dragon Apotheosis (Blindsense 60 ft., Breath 6d8, Half-Dragon Immunities)", "name" => "Dragon Apotheosis" }
    ]
  },
  {
    name: "Duelist",
    key: "duelist",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[balance bluff escape_artist jump listen perform sense_motive spot tumble],
    prerequisites: "BAB +6, Perform 3 ranks, Tumble 5 ranks, Dodge, Mobility, Weapon Finesse",
    description: "Swashbuckling fencer who adds Intelligence to AC while unarmored, gains +2/+4 Initiative, Precise Strike (+1d6/+2d6), and Elaborate Parry.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Canny Defense (+Int to AC while unarmored)", "name" => "Canny Defense" },
      { "level" => 2,  "stat" => "initiative", "type" => "untyped", "value" => 2, "name" => "Improved Reaction (+2 Initiative)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Enhanced Mobility (+4 AC vs AoO)", "name" => "Enhanced Mobility" },
      { "level" => 4,  "stat" => "reflex", "type" => "competence", "value" => 2, "name" => "Grace (+2 Competence Reflex)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Precise Strike +1d6", "name" => "Precise Strike +1d6" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Acrobatic Charge", "name" => "Acrobatic Charge" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Elaborate Parry", "name" => "Elaborate Parry" },
      { "level" => 8,  "stat" => "initiative", "type" => "untyped", "value" => 2, "name" => "Improved Reaction (+4 Initiative)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Deflect Arrows (Bonus)", "name" => "Deflect Arrows" },
      { "level" => 10, "stat" => "specAbil", "value" => "Precise Strike +2d6", "name" => "Precise Strike +2d6" }
    ]
  },
  {
    name: "Dwarven Defender",
    key: "dwarven_defender",
    category: "Prestige",
    hit_die: 12,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[craft listen sense_motive spot],
    prerequisites: "Dwarf, any lawful alignment, BAB +7, Dodge, Endurance, Toughness",
    description: "Immovable dwarven sentinel with escalating AC bonuses, Defensive Stance (+2 Str, +4 Con, +2 saves, +4 dodge AC), Uncanny Dodge, and Damage Reduction.",
    features: [
      { "level" => 1,  "stat" => "armor_class", "type" => "dodge", "value" => 1, "name" => "AC Bonus +1" },
      { "level" => 1,  "stat" => "specAbil", "value" => "Defensive Stance (1/day)", "name" => "Defensive Stance (1/day)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Uncanny Dodge", "name" => "Uncanny Dodge" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Defensive Stance (2/day)", "name" => "Defensive Stance (2/day)" },
      { "level" => 4,  "stat" => "armor_class", "type" => "dodge", "value" => 1, "name" => "AC Bonus +2" },
      { "level" => 4,  "stat" => "trap_sense", "type" => "untyped", "value" => 1, "name" => "Trap Sense +1" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Defensive Stance (3/day)", "name" => "Defensive Stance (3/day)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Damage Reduction 3/- & Improved Uncanny Dodge", "name" => "DR 3/- & Improved Uncanny Dodge" },
      { "level" => 7,  "stat" => "armor_class", "type" => "dodge", "value" => 1, "name" => "AC Bonus +3" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Defensive Stance (4/day)", "name" => "Defensive Stance (4/day)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Mobile Defense (5 ft. step in Defensive Stance)", "name" => "Mobile Defense" },
      { "level" => 8,  "stat" => "trap_sense", "type" => "untyped", "value" => 1, "name" => "Trap Sense +2" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Defensive Stance (5/day)", "name" => "Defensive Stance (5/day)" },
      { "level" => 10, "stat" => "armor_class", "type" => "dodge", "value" => 1, "name" => "AC Bonus +4" },
      { "level" => 10, "stat" => "specAbil", "value" => "Damage Reduction 6/-", "name" => "Damage Reduction 6/-" }
    ]
  },
  {
    name: "Eldritch Knight",
    key: "eldritch_knight",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[concentration craft decipher_script jump knowledge_arcana knowledge_nobility ride sense_motive spellcraft swim],
    prerequisites: "Proficiency with all martial weapons, ability to cast 3rd-level arcane spells",
    description: "Warrior-mage blending full Base Attack Bonus progression with 9/10 arcane spellcasting progression and a bonus combat feat.",
    features: [
      { "level" => 1, "name" => "Bonus Fighter Feat (1st)" },
      { "level" => 2, "stat" => "specAbil", "value" => "+1 Arcane Caster Level/Level (Levels 2–10)", "name" => "Spellcasting Progression (9/10)" }
    ]
  },
  {
    name: "Mystic Theurge",
    key: "mystic_theurge",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[concentration craft decipher_script knowledge_arcana knowledge_religion profession sense_motive spellcraft],
    prerequisites: "Knowledge (arcana) 6 ranks, Knowledge (religion) 6 ranks, ability to cast 2nd-level arcane spells and 2nd-level divine spells",
    description: "Dual-tradition spellcaster advancing both arcane and divine spellcasting simultaneously at every level.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "+1 Arcane & +1 Divine Caster Level per Level", "name" => "Dual Spellcasting Progression (10/10)" }
    ]
  },
  {
    name: "Shadowdancer",
    key: "shadowdancer",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      balance bluff climb decipher_script diplomacy disguise escape_artist hide jump
      listen move_silently perform profession search sleight_of_hand spot swim tumble use_rope
    ],
    prerequisites: "Hide 10 ranks, Move Silently 8 ranks, Perform (dance) 5 ranks, Combat Reflexes, Dodge, Mobility",
    description: "Supernatural shadow-stepper with Hide in Plain Sight, Evasion, Darkvision, Shadow Illusion, Summon Shadow companion, Shadow Jump, and Defensive Roll.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Hide in Plain Sight", "name" => "Hide in Plain Sight" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Evasion, Darkvision 60 ft., & Uncanny Dodge", "name" => "Evasion, Darkvision & Uncanny Dodge" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Shadow Illusion & Summon Shadow", "name" => "Shadow Illusion & Summon Shadow" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Shadow Jump (20 ft.)", "name" => "Shadow Jump (20 ft.)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Defensive Roll & Improved Uncanny Dodge", "name" => "Defensive Roll & Improved Uncanny Dodge" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Shadow Jump (40 ft.)", "name" => "Shadow Jump (40 ft.)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Slippery Mind", "name" => "Slippery Mind" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Shadow Jump (80 ft.)", "name" => "Shadow Jump (80 ft.)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Shadow Jump (160 ft.) & Improved Evasion", "name" => "Shadow Jump (160 ft.) & Improved Evasion" }
    ]
  },
  {
    name: "Thaumaturgist",
    key: "thaumaturgist",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[concentration craft diplomacy knowledge_planes knowledge_religion profession sense_motive speak_language spellcraft],
    prerequisites: "Spell Focus (conjuration), ability to cast Lesser Planar Ally",
    description: "Master planar summoner with full spellcasting progression, Improved Ally, Augment Summoning, Extended Summoning, Contingent Conjuration, and Planar Cohort.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Improved Ally (half planar ally payment)", "name" => "Improved Ally" },
      { "level" => 2, "stat" => "specAbil", "value" => "Augment Summoning (Bonus Feat)", "name" => "Augment Summoning" },
      { "level" => 3, "stat" => "specAbil", "value" => "Extended Summoning (free Extend Spell on summons)", "name" => "Extended Summoning" },
      { "level" => 4, "stat" => "specAbil", "value" => "Contingent Conjuration", "name" => "Contingent Conjuration" },
      { "level" => 5, "stat" => "specAbil", "value" => "Planar Cohort", "name" => "Planar Cohort" }
    ]
  },
  {
    name: "Adept",
    key: "adept",
    category: "NPC",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft handle_animal heal knowledge_arcana knowledge_dungeoneering
      knowledge_history knowledge_local knowledge_nature knowledge_religion knowledge_planes
      profession spellcraft survival
    ],
    prerequisites: nil,
    description: "NPC divine spellcaster who gains a familiar at 2nd level and casts up to 5th-level spells.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Divine Spellcasting (Wis-based)", "name" => "Divine Spellcasting" },
      { "level" => 2, "stat" => "specAbil", "value" => "Summon Familiar", "name" => "Summon Familiar" }
    ]
  },
  {
    name: "Aristocrat",
    key: "aristocrat",
    category: "NPC",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      appraise bluff diplomacy disguise forgery gather_information handle_animal intimidate
      knowledge_arcana knowledge_dungeoneering knowledge_history knowledge_local
      knowledge_nature knowledge_religion knowledge_planes listen perform ride
      sense_motive speak_language spot swim survival
    ],
    prerequisites: nil,
    description: "NPC noble or officer proficient with all simple and martial weapons, all armor, and shields.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Martial Weapons & All Armor/Shields", "name" => "Weapon & Armor Proficiency" }
    ]
  },
  {
    name: "Commoner",
    key: "commoner",
    category: "NPC",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[climb craft handle_animal jump listen profession ride spot swim use_rope],
    prerequisites: nil,
    description: "Everyday laborer or townsfolk proficient with one simple weapon and no armor.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "One Simple Weapon Proficiency", "name" => "Weapon Proficiency" }
    ]
  },
  {
    name: "Expert",
    key: "expert",
    category: "NPC",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb concentration craft decipher_script diplomacy
      disable_device disguise escape_artist forgery gather_information handle_animal
      heal hide intimidate jump knowledge_arcana knowledge_dungeoneering
      knowledge_history knowledge_local knowledge_nature knowledge_religion
      knowledge_planes listen move_silently open_lock perform profession ride
      search sense_motive sleight_of_hand spellcraft spot survival swim tumble
      use_magic_device use_rope
    ],
    prerequisites: nil,
    description: "Skilled artisan, sailor, or specialist who treats any 10 chosen skills as class skills.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Simple Weapons & Light Armor", "name" => "Weapon & Armor Proficiency" },
      { "level" => 1, "stat" => "specAbil", "value" => "Any 10 Class Skills", "name" => "Specialized Training" }
    ]
  },
  {
    name: "Warrior",
    key: "warrior",
    category: "NPC",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[climb handle_animal intimidate jump ride swim],
    prerequisites: nil,
    description: "Rank-and-file guard, soldier, or marine trained in all simple/martial weapons, all armor, and shields.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Martial Weapons, All Armor & Tower Shields", "name" => "Weapon & Armor Proficiency" }
    ]
  }
]

CharacterClassSeeder.seed_book("Dungeon Master's Guide", dmg_classes)
