# db/seeds/character_classes.rb
puts "Seeding D&D 3.5e Character Classes..."

character_classes = [
  {
    name: "Fighter",
    key: "fighter",
    category: "Base",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[climb craft handle_animal intimidate jump ride swim],
    prerequisites: nil,
    description: "Master of martial combat, proficient with all simple and martial weapons, all armor, and shields (including tower shields). Gains bonus combat feats at 1st level and every even-numbered level.",
    features: [
      { "level" => 1, "name" => "Bonus Combat Feat (1st)" },
      { "level" => 2, "name" => "Bonus Combat Feat (2nd)" },
      { "level" => 4, "name" => "Bonus Combat Feat (4th)" },
      { "level" => 6, "name" => "Bonus Combat Feat (6th)" },
      { "level" => 8, "name" => "Bonus Combat Feat (8th)" },
      { "level" => 10, "name" => "Bonus Combat Feat (10th)" },
      { "level" => 12, "name" => "Bonus Combat Feat (12th)" },
      { "level" => 14, "name" => "Bonus Combat Feat (14th)" },
      { "level" => 16, "name" => "Bonus Combat Feat (16th)" },
      { "level" => 18, "name" => "Bonus Combat Feat (18th)" },
      { "level" => 20, "name" => "Bonus Combat Feat (20th)" }
    ]
  },
  {
    name: "Rogue",
    key: "rogue",
    category: "Base",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 8,
    class_skills: %w[
      appraise balance bluff climb craft decipher_script diplomacy disable_device
      disguise escape_artist forgery gather_information hide intimidate jump
      knowledge_local listen move_silently open_lock perform profession search
      sense_motive sleight_of_hand spot swim tumble use_magic_device use_rope
    ],
    prerequisites: nil,
    description: "Agile skill specialist and precision striker with Sneak Attack, Trapfinding, Evasion, and Uncanny Dodge.",
    features: [
      { "level" => 1,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 1,  "stat" => "specAbil", "value" => "Trapfinding", "name" => "Trapfinding" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Evasion", "name" => "Evasion" },
      { "level" => 3,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 3,  "stat" => "trap_sense", "type" => "untyped", "value" => 1, "name" => "Trap Sense +1" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Uncanny Dodge", "name" => "Uncanny Dodge" },
      { "level" => 5,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" },
      { "level" => 6,  "stat" => "trap_sense", "type" => "untyped", "value" => 1, "name" => "Trap Sense +2" },
      { "level" => 7,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +4d6" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Improved Uncanny Dodge", "name" => "Improved Uncanny Dodge" },
      { "level" => 9,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +5d6" },
      { "level" => 9,  "stat" => "trap_sense", "type" => "untyped", "value" => 1, "name" => "Trap Sense +3" },
      { "level" => 11, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +6d6" },
      { "level" => 13, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +7d6" },
      { "level" => 15, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +8d6" },
      { "level" => 17, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +9d6" },
      { "level" => 19, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +10d6" }
    ]
  },
  {
    name: "Ranger",
    key: "ranger",
    category: "Base",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      climb concentration craft handle_animal heal hide jump
      knowledge_dungeoneering knowledge_geography knowledge_nature
      listen move_silently profession ride search spot survival swim use_rope
    ],
    prerequisites: nil,
    description: "Skilled hunter and tracker with Favored Enemy bonuses, Combat Style (Archery or Two-Weapon), Animal Companion, and Woodland Stride.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Wild Empathy", "name" => "Wild Empathy" },
      { "level" => 1,  "name" => "1st Favored Enemy (+2)" },
      { "level" => 2,  "name" => "Combat Style" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Animal Companion", "name" => "Animal Companion" },
      { "level" => 5,  "name" => "2nd Favored Enemy" },
      { "level" => 6,  "name" => "Improved Combat Style" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Woodland Stride", "name" => "Woodland Stride" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Swift Tracker", "name" => "Swift Tracker" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Evasion", "name" => "Evasion" },
      { "level" => 10, "name" => "3rd Favored Enemy" },
      { "level" => 11, "name" => "Combat Style Mastery" },
      { "level" => 13, "stat" => "specAbil", "value" => "Camouflage", "name" => "Camouflage" },
      { "level" => 15, "name" => "4th Favored Enemy" },
      { "level" => 17, "stat" => "specAbil", "value" => "Hide in Plain Sight", "name" => "Hide in Plain Sight" },
      { "level" => 20, "name" => "5th Favored Enemy" }
    ]
  },
  {
    name: "Scout",
    key: "scout",
    category: "Base",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 8,
    class_skills: %w[
      balance climb craft disable_device escape_artist hide jump
      knowledge_dungeoneering knowledge_geography knowledge_nature
      listen move_silently ride search sense_motive speak_language
      spot survival swim tumble use_rope
    ],
    prerequisites: nil,
    description: "Mobile skirmisher (Complete Adventurer) who gains bonus precision damage and competence AC when moving at least 10 feet, plus Uncanny Dodge, Battle Fortitude, and Fast Movement.",
    features: [
      { "level" => 1,  "stat" => "skirmish_dice", "type" => "untyped", "value" => 1, "name" => "Skirmish (+1d6)" },
      { "level" => 1,  "stat" => "specAbil", "value" => "Trapfinding", "name" => "Trapfinding" },
      { "level" => 2,  "stat" => "fortitude", "type" => "competence", "value" => 1, "name" => "Battle Fortitude +1" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Uncanny Dodge", "name" => "Uncanny Dodge" },
      { "level" => 3,  "stat" => "skirmish_ac", "type" => "competence", "value" => 1, "name" => "Skirmish (+1d6, +1 AC)" },
      { "level" => 3,  "stat" => "speed", "type" => "enhancement", "value" => 10, "name" => "Fast Movement +10 ft." },
      { "level" => 5,  "stat" => "skirmish_dice", "type" => "untyped", "value" => 1, "name" => "Skirmish (+2d6, +1 AC)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Evasion", "name" => "Evasion" },
      { "level" => 7,  "stat" => "skirmish_ac", "type" => "competence", "value" => 1, "name" => "Skirmish (+2d6, +2 AC)" },
      { "level" => 9,  "stat" => "skirmish_dice", "type" => "untyped", "value" => 1, "name" => "Skirmish (+3d6, +2 AC)" },
      { "level" => 11, "stat" => "skirmish_ac", "type" => "competence", "value" => 1, "name" => "Skirmish (+3d6, +3 AC)" },
      { "level" => 11, "stat" => "fortitude", "type" => "competence", "value" => 1, "name" => "Battle Fortitude +2" },
      { "level" => 11, "stat" => "speed", "type" => "enhancement", "value" => 10, "name" => "Fast Movement +20 ft." },
      { "level" => 13, "stat" => "skirmish_dice", "type" => "untyped", "value" => 1, "name" => "Skirmish (+4d6, +3 AC)" },
      { "level" => 15, "stat" => "skirmish_ac", "type" => "competence", "value" => 1, "name" => "Skirmish (+4d6, +4 AC)" },
      { "level" => 17, "stat" => "skirmish_dice", "type" => "untyped", "value" => 1, "name" => "Skirmish (+5d6, +4 AC)" },
      { "level" => 19, "stat" => "skirmish_ac", "type" => "competence", "value" => 1, "name" => "Skirmish (+5d6, +5 AC)" }
    ]
  },
    {
    name: "Dervish",
    key: "dervish",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb craft escape_artist jump listen perform profession swim tumble
    ],
    prerequisites: "BAB +5, Combat Expertise, Dodge, Mobility, Weapon Focus (any slashing weapon), Perform (dance) 3 ranks, Tumble 3 ranks",
    description: "Whirling blade-dancer prestige class (Complete Warrior) who enters a deadly dervish dance, treats scimitars as light weapons, and gains AC and movement mastery while unarmored or in light armor.",
    features: [
      { "level" => 1,  "stat" => "armor_class", "type" => "untyped", "value" => 1, "name" => "AC Bonus +1" },
      { "level" => 1,  "stat" => "specAbil", "value" => "Dervish Dance (1/day)", "name" => "Dervish Dance (1/day)" },
      { "level" => 1,  "stat" => "specAbil", "value" => "Movement Mastery", "name" => "Movement Mastery" },
      { "level" => 1,  "stat" => "specAbil", "value" => "Slashing Blades", "name" => "Slashing Blades" },
      { "level" => 2,  "stat" => "speed", "type" => "enhancement", "value" => 5, "name" => "Fast Movement +5 ft." },
      { "level" => 3,  "stat" => "specAbil", "value" => "Spring Attack (Bonus)", "name" => "Spring Attack" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Dance of Death (Cleave)", "name" => "Dance of Death" },
      { "level" => 5,  "stat" => "armor_class", "type" => "untyped", "value" => 1, "name" => "AC Bonus +2" },
      { "level" => 5,  "stat" => "speed", "type" => "enhancement", "value" => 5, "name" => "Fast Movement +10 ft." },
      { "level" => 6,  "stat" => "specAbil", "value" => "Improved Reaction (+2 Init)", "name" => "Improved Reaction" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Elaborate Parry (+4 Fight Defensively)", "name" => "Elaborate Parry" },
      { "level" => 8,  "stat" => "speed", "type" => "enhancement", "value" => 5, "name" => "Fast Movement +15 ft." },
      { "level" => 9,  "stat" => "armor_class", "type" => "untyped", "value" => 1, "name" => "AC Bonus +3" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Tireless Dance", "name" => "Tireless Dance" },
      { "level" => 10, "stat" => "specAbil", "value" => "A Thousand Cuts", "name" => "A Thousand Cuts" }
    ]
  },
  {
    name: "Barbarian",
    key: "barbarian",
    category: "Base",
    hit_die: 12,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      climb craft handle_animal intimidate jump listen ride survival swim
    ],
    prerequisites: nil,
    description: "Fierce warrior with Rage, Fast Movement (+10 ft.), Uncanny Dodge, Trap Sense, and Damage Reduction.",
    features: [
      { "level" => 1,  "stat" => "speed", "type" => "enhancement", "value" => 10, "name" => "Fast Movement +10 ft." },
      { "level" => 1,  "stat" => "specAbil", "value" => "Rage (1/day)", "name" => "Rage (1/day)" },
      { "level" => 1,  "stat" => "specAbil", "value" => "Illiteracy", "name" => "Illiteracy" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Uncanny Dodge", "name" => "Uncanny Dodge" },
      { "level" => 3,  "stat" => "trap_sense", "type" => "untyped", "value" => 1, "name" => "Trap Sense +1" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Rage (2/day)", "name" => "Rage (2/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Improved Uncanny Dodge", "name" => "Improved Uncanny Dodge" },
      { "level" => 6,  "stat" => "trap_sense", "type" => "untyped", "value" => 1, "name" => "Trap Sense +2" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Damage Reduction 1/-", "name" => "Damage Reduction 1/-" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Rage (3/day)", "name" => "Rage (3/day)" },
      { "level" => 9,  "stat" => "trap_sense", "type" => "untyped", "value" => 1, "name" => "Trap Sense +3" },
      { "level" => 10, "stat" => "specAbil", "value" => "Damage Reduction 2/-", "name" => "Damage Reduction 2/-" },
      { "level" => 11, "stat" => "specAbil", "value" => "Greater Rage", "name" => "Greater Rage" },
      { "level" => 12, "stat" => "trap_sense", "type" => "untyped", "value" => 1, "name" => "Trap Sense +4" },
      { "level" => 12, "stat" => "specAbil", "value" => "Rage (4/day)", "name" => "Rage (4/day)" },
      { "level" => 13, "stat" => "specAbil", "value" => "Damage Reduction 3/-", "name" => "Damage Reduction 3/-" },
      { "level" => 14, "stat" => "specAbil", "value" => "Indomitable Will", "name" => "Indomitable Will" },
      { "level" => 15, "stat" => "trap_sense", "type" => "untyped", "value" => 1, "name" => "Trap Sense +5" },
      { "level" => 16, "stat" => "specAbil", "value" => "Damage Reduction 4/-", "name" => "Damage Reduction 4/-" },
      { "level" => 16, "stat" => "specAbil", "value" => "Rage (5/day)", "name" => "Rage (5/day)" },
      { "level" => 17, "stat" => "specAbil", "value" => "Tireless Rage", "name" => "Tireless Rage" },
      { "level" => 18, "stat" => "trap_sense", "type" => "untyped", "value" => 1, "name" => "Trap Sense +6" },
      { "level" => 19, "stat" => "specAbil", "value" => "Damage Reduction 5/-", "name" => "Damage Reduction 5/-" },
      { "level" => 20, "stat" => "specAbil", "value" => "Mighty Rage (6/day)", "name" => "Mighty Rage (6/day)" }
    ]
  },
  {
    name: "Bard",
    key: "bard",
    category: "Base",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb concentration craft decipher_script diplomacy
      disguise escape_artist gather_information hide jump knowledge_arcana
      knowledge_architecture knowledge_dungeoneering knowledge_geography
      knowledge_history knowledge_local knowledge_nature knowledge_nobility
      knowledge_religion knowledge_planes listen move_silently perform profession
      sense_motive sleight_of_hand speak_language spellcraft swim tumble use_magic_device
    ],
    prerequisites: nil,
    description: "Charismatic arcane spellcaster and performer with Bardic Music (Inspire Courage, Fascinate, Inspire Competence, Inspire Greatness) and Bardic Knowledge.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Bardic Music (Inspire Courage +1)", "name" => "Bardic Music & Inspire Courage +1" },
      { "level" => 1,  "stat" => "specAbil", "value" => "Bardic Knowledge", "name" => "Bardic Knowledge" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Inspire Competence", "name" => "Inspire Competence" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Suggestion", "name" => "Suggestion" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Inspire Courage +2", "name" => "Inspire Courage +2" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Inspire Greatness", "name" => "Inspire Greatness" },
      { "level" => 12, "stat" => "specAbil", "value" => "Song of Freedom", "name" => "Song of Freedom" },
      { "level" => 14, "stat" => "specAbil", "value" => "Inspire Courage +3", "name" => "Inspire Courage +3" },
      { "level" => 15, "stat" => "specAbil", "value" => "Inspire Heroics", "name" => "Inspire Heroics" },
      { "level" => 18, "stat" => "specAbil", "value" => "Mass Suggestion", "name" => "Mass Suggestion" },
      { "level" => 20, "stat" => "specAbil", "value" => "Inspire Courage +4", "name" => "Inspire Courage +4" }
    ]
  },
    {
    name: "Monk",
    key: "monk",
    category: "Base",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb concentration craft diplomacy escape_artist hide jump
      knowledge_arcana knowledge_religion listen move_silently perform profession
      sense_motive spot swim tumble
    ],
    prerequisites: nil,
    description: "Unarmed martial artist with Flurry of Blows, Unarmed Strike progression, Wisdom-to-AC, Evasion, Ki Strike, Still Mind, and Fast Movement.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Flurry of Blows", "name" => "Flurry of Blows" },
      { "level" => 1,  "stat" => "specAbil", "value" => "AC Bonus (Wis)", "name" => "Unarmored AC Bonus (Wis)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Evasion", "name" => "Evasion" },
      { "level" => 3,  "stat" => "speed", "type" => "enhancement", "value" => 10, "name" => "Fast Movement +10 ft." },
      { "level" => 3,  "stat" => "specAbil", "value" => "Still Mind (+2 vs Enchantment)", "name" => "Still Mind" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Ki Strike (Magic)", "name" => "Ki Strike (Magic)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Slow Fall 20 ft.", "name" => "Slow Fall 20 ft." },
      { "level" => 5,  "stat" => "armor_class", "type" => "untyped", "value" => 1, "name" => "AC Bonus +1" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Purity of Body", "name" => "Purity of Body" },
      { "level" => 6,  "stat" => "speed", "type" => "enhancement", "value" => 10, "name" => "Fast Movement +20 ft." },
      { "level" => 7,  "stat" => "specAbil", "value" => "Wholeness of Body", "name" => "Wholeness of Body" },
      { "level" => 9,  "stat" => "speed", "type" => "enhancement", "value" => 10, "name" => "Fast Movement +30 ft." },
      { "level" => 9,  "stat" => "specAbil", "value" => "Improved Evasion", "name" => "Improved Evasion" },
      { "level" => 10, "stat" => "armor_class", "type" => "untyped", "value" => 1, "name" => "AC Bonus +2" },
      { "level" => 10, "stat" => "specAbil", "value" => "Ki Strike (Lawful)", "name" => "Ki Strike (Lawful)" },
      { "level" => 11, "stat" => "specAbil", "value" => "Diamond Body", "name" => "Diamond Body" },
      { "level" => 12, "stat" => "speed", "type" => "enhancement", "value" => 10, "name" => "Fast Movement +40 ft." },
      { "level" => 12, "stat" => "specAbil", "value" => "Abundant Step", "name" => "Abundant Step" },
      { "level" => 13, "stat" => "specAbil", "value" => "Diamond Soul (SR 10 + Monk Level)", "name" => "Diamond Soul" },
      { "level" => 15, "stat" => "armor_class", "type" => "untyped", "value" => 1, "name" => "AC Bonus +3" },
      { "level" => 15, "stat" => "speed", "type" => "enhancement", "value" => 10, "name" => "Fast Movement +50 ft." },
      { "level" => 15, "stat" => "specAbil", "value" => "Quivering Palm", "name" => "Quivering Palm" },
      { "level" => 16, "stat" => "specAbil", "value" => "Ki Strike (Adamantine)", "name" => "Ki Strike (Adamantine)" },
      { "level" => 17, "stat" => "specAbil", "value" => "Timeless Body / Tongue of Sun and Moon", "name" => "Timeless Body" },
      { "level" => 18, "stat" => "speed", "type" => "enhancement", "value" => 10, "name" => "Fast Movement +60 ft." },
      { "level" => 19, "stat" => "specAbil", "value" => "Empty Body", "name" => "Empty Body" },
      { "level" => 20, "stat" => "armor_class", "type" => "untyped", "value" => 1, "name" => "AC Bonus +4" },
      { "level" => 20, "stat" => "specAbil", "value" => "Perfect Self (DR 10/magic)", "name" => "Perfect Self" }
    ]
  },
  {
    name: "Paladin",
    key: "paladin",
    category: "Base",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy handle_animal heal knowledge_nobility
      knowledge_religion profession ride sense_motive
    ],
    prerequisites: nil,
    description: "Holy champion with Aura of Good, Detect Evil, Smite Evil, Divine Grace (+Cha to all saves), Lay on Hands, Aura of Courage, Turn Undead, and Special Mount.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Aura of Good / Detect Evil", "name" => "Aura of Good & Detect Evil" },
      { "level" => 1,  "stat" => "specAbil", "value" => "Smite Evil (1/day)", "name" => "Smite Evil (1/day)" },
      { "level" => 2,  "stat" => "divine_grace", "value" => 1, "name" => "Divine Grace (+Cha to Saves)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Lay on Hands", "name" => "Lay on Hands" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Aura of Courage / Divine Health", "name" => "Aura of Courage & Divine Health" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Turn Undead", "name" => "Turn Undead" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Smite Evil (2/day)", "name" => "Smite Evil (2/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Special Mount", "name" => "Special Mount" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Remove Disease (1/week)", "name" => "Remove Disease (1/week)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Smite Evil (3/day)", "name" => "Smite Evil (3/day)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Smite Evil (4/day)", "name" => "Smite Evil (4/day)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Smite Evil (5/day)", "name" => "Smite Evil (5/day)" }
    ]
  },
  {
    name: "Cleric",
    key: "cleric",
    category: "Base",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal knowledge_arcana knowledge_history
      knowledge_religion knowledge_planes profession spellcraft
    ],
    prerequisites: nil,
    description: "Divine spellcaster and channeler of positive or negative energy with Turn/Rebuke Undead, Spontaneous Casting, and two chosen Deity Domains.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Turn or Rebuke Undead", "name" => "Turn or Rebuke Undead" },
      { "level" => 1, "stat" => "specAbil", "value" => "Spontaneous Casting (Cure/Inflict)", "name" => "Spontaneous Casting" },
      { "level" => 1, "stat" => "specAbil", "value" => "Aura & Domains (2)", "name" => "Aura & Domains" }
    ]
  },
  {
    name: "Druid",
    key: "druid",
    category: "Base",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft diplomacy handle_animal heal knowledge_nature
      listen profession ride spellcraft spot survival swim
    ],
    prerequisites: nil,
    description: "Primal divine spellcaster with Animal Companion, Nature Sense (+2 Knowledge [nature] and Survival), Wild Empathy, Woodland Stride, Trackless Step, Wild Shape, and Venom Immunity.",
    features: [
      { "level" => 1,  "stat" => "knowledge_nature", "type" => "untyped", "value" => 2, "name" => "Nature Sense (+2 Knowledge [nature])" },
      { "level" => 1,  "stat" => "survival", "type" => "untyped", "value" => 2, "name" => "Nature Sense (+2 Survival)" },
      { "level" => 1,  "stat" => "specAbil", "value" => "Animal Companion", "name" => "Animal Companion" },
      { "level" => 1,  "stat" => "specAbil", "value" => "Wild Empathy", "name" => "Wild Empathy" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Woodland Stride", "name" => "Woodland Stride" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Trackless Step", "name" => "Trackless Step" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Resist Nature's Lure (+4 vs Fey)", "name" => "Resist Nature's Lure" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Wild Shape (1/day)", "name" => "Wild Shape (1/day)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Wild Shape (2/day)", "name" => "Wild Shape (2/day)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Wild Shape (3/day)", "name" => "Wild Shape (3/day)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Wild Shape (Large)", "name" => "Wild Shape (Large)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Venom Immunity", "name" => "Venom Immunity" },
      { "level" => 10, "stat" => "specAbil", "value" => "Wild Shape (4/day)", "name" => "Wild Shape (4/day)" },
      { "level" => 11, "stat" => "specAbil", "value" => "Wild Shape (Tiny)", "name" => "Wild Shape (Tiny)" },
      { "level" => 12, "stat" => "specAbil", "value" => "Wild Shape (Plant)", "name" => "Wild Shape (Plant)" },
      { "level" => 13, "stat" => "specAbil", "value" => "A Thousand Faces", "name" => "A Thousand Faces" },
      { "level" => 14, "stat" => "specAbil", "value" => "Wild Shape (5/day)", "name" => "Wild Shape (5/day)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Timeless Body / Wild Shape (Huge)", "name" => "Timeless Body & Wild Shape (Huge)" },
      { "level" => 16, "stat" => "specAbil", "value" => "Wild Shape (Elemental 1/day)", "name" => "Wild Shape (Elemental 1/day)" },
      { "level" => 18, "stat" => "specAbil", "value" => "Wild Shape (6/day, Elemental 2/day)", "name" => "Wild Shape (6/day)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Wild Shape (Elemental 3/day, Huge Elemental)", "name" => "Wild Shape (Huge Elemental)" }
    ]
  },
  {
    name: "Sorcerer",
    key: "sorcerer",
    category: "Base",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft knowledge_arcana profession spellcraft
    ],
    prerequisites: nil,
    description: "Spontaneous arcane spellcaster with innate magical bloodline, Summon Familiar, and flexible daily spell slots.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Summon Familiar", "name" => "Summon Familiar" },
      { "level" => 1, "stat" => "specAbil", "value" => "Spontaneous Arcane Casting (Cha)", "name" => "Spontaneous Arcane Casting" }
    ]
  },
  {
    name: "Wizard",
    key: "wizard",
    category: "Base",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft decipher_script knowledge_arcana knowledge_architecture
      knowledge_dungeoneering knowledge_geography knowledge_history knowledge_local
      knowledge_nature knowledge_nobility knowledge_religion knowledge_planes
      profession spellcraft
    ],
    prerequisites: nil,
    description: "Scholarly arcane spellcaster who prepares spells from a spellbook, gains Summon Familiar, Scribe Scroll at 1st level, and bonus metamagic/item creation feats every 5 levels.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Summon Familiar", "name" => "Summon Familiar" },
      { "level" => 1,  "stat" => "specAbil", "value" => "Scribe Scroll (Bonus Feat)", "name" => "Scribe Scroll" },
      { "level" => 5,  "name" => "Bonus Wizard Feat (5th)" },
      { "level" => 10, "name" => "Bonus Wizard Feat (10th)" },
      { "level" => 15, "name" => "Bonus Wizard Feat (15th)" },
      { "level" => 20, "name" => "Bonus Wizard Feat (20th)" }
    ]
  }
]

character_classes.each do |attrs|
  cc = CharacterClass.find_or_initialize_by(key: attrs[:key])
  cc.update!(attrs)
end

puts "Character Classes seeded: #{CharacterClass.count}"

# ==========================================
# ASSIGN STARTING CLASS LEVELS TO PHEARON & AVERY
# ==========================================

if (phearon = Character.find_by(name: "Phearon"))
  phearon_classes = [
    { key: "rogue", level: 6, notes: "Sneak Attack +3d6, Evasion, Uncanny Dodge, Trap Sense +2" }
  ]

  phearon_classes.each do |entry|
    cc = CharacterClass.find_by!(key: entry[:key])
    ccl = phearon.character_class_levels.find_or_initialize_by(character_class: cc)
    ccl.update!(level: entry[:level], notes: entry[:notes])
  end
  puts "Assigned #{phearon.class_summary} to Phearon."
end

if (roberts = Character.find_by(name: "Roberts"))
  roberts_classes = [
    { key: "rogue", level: 6, notes: "Sneak Attack +3d6, Evasion, Uncanny Dodge, Trap Sense +2" }
  ]

  roberts_classes.each do |entry|
    cc = CharacterClass.find_by!(key: entry[:key])
    ccl = roberts.character_class_levels.find_or_initialize_by(character_class: cc)
    ccl.update!(level: entry[:level], notes: entry[:notes])
  end
  puts "Assigned #{roberts.class_summary} to Roberts."
end

if (francis = Character.find_by(name: "Francis Fry"))
  francis_classes = [
    { key: "rogue", level: 6, notes: "Sneak Attack +3d6, Evasion, Uncanny Dodge, Trap Sense +2" }
  ]

  francis_classes.each do |entry|
    cc = CharacterClass.find_by!(key: entry[:key])
    ccl = francis.character_class_levels.find_or_initialize_by(character_class: cc)
    ccl.update!(level: entry[:level], notes: entry[:notes])
  end
  puts "Assigned #{francis.class_summary} to Francis."
end

if (avery = Character.find_by(name: "Avery"))
  avery_classes = [
    { key: "ranger",  level: 4, notes: "Favored Enemy, Combat Style, Animal Companion" },
    { key: "scout",   level: 4, notes: "Skirmish (+1d6, +1 AC), Battle Fortitude +1, Fast Movement +10 ft." },
    { key: "dervish", level: 2, notes: "Dervish Dance, AC Bonus +1, Fast Movement +5 ft." }
  ]

  avery_classes.each do |entry|
    cc = CharacterClass.find_by!(key: entry[:key])
    ccl = avery.character_class_levels.find_or_initialize_by(character_class: cc)
    ccl.update!(level: entry[:level], notes: entry[:notes])
  end
  puts "Assigned #{avery.class_summary} to Avery."
end
