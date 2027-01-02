# db/seeds/character_classes/complete_adventurer.rb
complete_adventurer_classes = [
  {
    name: "Ninja",
    key: "ninja",
    category: "Base",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      balance bluff climb concentration craft disable_device disguise escape_artist
      gather_information hide jump listen move_silently open_lock search
      sense_motive sleight_of_hand spot swim tumble
    ],
    prerequisites: nil,
    description: "Stealthy ki-channeling operative who uses Ghost Step to turn invisible, strikes with Sudden Strike (+1d6 to +10d6), adds Wisdom to AC when unarmored, and masters poison and acrobatics.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Ki Power, Sudden Strike +1d6, & Trapfinding", "name" => "Ki Power, Sudden Strike +1d6 & Trapfinding" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Ghost Step (Invisibility) & AC Bonus (Wis)", "name" => "Ghost Step (Invisibility) & AC Bonus" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Sudden Strike +2d6 & Poison Use", "name" => "Sudden Strike +2d6 & Poison Use" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Great Leap", "name" => "Great Leap" },
      { "level" => 5,  "stat" => "armor_class", "type" => "untyped", "value" => 1, "name" => "AC Bonus +1 & Sudden Strike +3d6" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Acrobatics +2 & Ki Dodge", "name" => "Acrobatics +2 & Ki Dodge" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Sudden Strike +4d6 & Speed Climb", "name" => "Sudden Strike +4d6 & Speed Climb" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Ghost Step (Ethereal)", "name" => "Ghost Step (Ethereal)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Sudden Strike +5d6", "name" => "Sudden Strike +5d6" },
      { "level" => 10, "stat" => "armor_class", "type" => "untyped", "value" => 1, "name" => "AC Bonus +2 & Ghost Strike" },
      { "level" => 11, "stat" => "specAbil", "value" => "Sudden Strike +6d6", "name" => "Sudden Strike +6d6" },
      { "level" => 12, "stat" => "specAbil", "value" => "Acrobatics +4 & Evasion", "name" => "Acrobatics +4 & Evasion" },
      { "level" => 13, "stat" => "specAbil", "value" => "Sudden Strike +7d6", "name" => "Sudden Strike +7d6" },
      { "level" => 14, "stat" => "specAbil", "value" => "Ghost Mind", "name" => "Ghost Mind" },
      { "level" => 15, "stat" => "armor_class", "type" => "untyped", "value" => 1, "name" => "AC Bonus +3 & Sudden Strike +8d6" },
      { "level" => 16, "stat" => "specAbil", "value" => "Ghost Sight", "name" => "Ghost Sight" },
      { "level" => 17, "stat" => "specAbil", "value" => "Sudden Strike +9d6", "name" => "Sudden Strike +9d6" },
      { "level" => 18, "stat" => "specAbil", "value" => "Acrobatics +6 & Greater Ki Dodge", "name" => "Acrobatics +6 & Greater Ki Dodge" },
      { "level" => 19, "stat" => "specAbil", "value" => "Sudden Strike +10d6", "name" => "Sudden Strike +10d6" },
      { "level" => 20, "stat" => "armor_class", "type" => "untyped", "value" => 1, "name" => "AC Bonus +4 & Ghost Walk" }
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
    description: "Mobile skirmisher who gains bonus precision damage and competence AC when moving at least 10 feet, plus Uncanny Dodge, Battle Fortitude, and Fast Movement.",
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
    name: "Spellthief",
    key: "spellthief",
    category: "Base",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise bluff climb concentration craft decipher_script disable_device escape_artist
      gather_information hide jump knowledge_arcana knowledge_local listen move_silently
      open_lock search speak_language spellcraft spot swim tumble use_magic_device
    ],
    prerequisites: nil,
    description: "Arcane trickster-warrior who siphons prepared spells, spell effects, energy resistances, and spell-like abilities from foes via Sneak Attack.",
    features: [
      { "level" => 1,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 1,  "stat" => "specAbil", "value" => "Steal Spell (0-1st) & Trapfinding", "name" => "Steal Spell & Trapfinding" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Detect Magic & Spellgrace +1", "name" => "Detect Magic & Spellgrace +1" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Steal Spell Effect", "name" => "Steal Spell Effect" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Arcane Spells (Cha) & Steal Spell (2nd)", "name" => "Arcane Spells & Steal Spell (2nd)" },
      { "level" => 5,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Steal Energy Resistance 10", "name" => "Steal Energy Resistance 10" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Absorb Spell", "name" => "Absorb Spell" },
      { "level" => 9,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" },
      { "level" => 11, "stat" => "specAbil", "value" => "Spellgrace +2", "name" => "Spellgrace +2" },
      { "level" => 13, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +4d6" },
      { "level" => 13, "stat" => "specAbil", "value" => "Steal Spell-Like Ability", "name" => "Steal Spell-Like Ability" },
      { "level" => 17, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +5d6" },
      { "level" => 19, "stat" => "specAbil", "value" => "Spellgrace +3", "name" => "Spellgrace +3" },
      { "level" => 20, "stat" => "specAbil", "value" => "Absorb Spell (Immediate) & Steal Spell (9th)", "name" => "Absorb Spell (Immediate)" }
    ]
  },
  {
    name: "Animal Lord",
    key: "animal_lord",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[balance climb handle_animal hide jump knowledge_nature listen move_silently spot survival swim],
    prerequisites: "BAB +5, Handle Animal 6 ranks, Knowledge (nature) 6 ranks, Survival 4 ranks, one totem-related skill 4 ranks, Endurance, Track",
    description: "Primal champion bonded to a specific animal group (such as Catlord, Wolflord, or Bearlord) who gains animal senses, wild empathy, summoning, and totem wild shape.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Animal Bond, Detect Animals, & Wild Empathy", "name" => "Animal Bond, Detect Animals & Wild Empathy" },
      { "level" => 2,  "stat" => "specAbil", "value" => "First Totem Aspect", "name" => "First Totem Aspect" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Share Form (1/day) & Animal Sense", "name" => "Share Form (1/day) & Animal Sense" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Summon Totem Animal (1/day)", "name" => "Summon Totem Animal (1/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Second Totem Aspect", "name" => "Second Totem Aspect" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Share Form (2/day) & Greater Animal Sense", "name" => "Share Form (2/day) & Greater Animal Sense" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Summon Totem Animal (2/day)", "name" => "Summon Totem Animal (2/day)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Third Totem Aspect", "name" => "Third Totem Aspect" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Share Form (3/day)", "name" => "Share Form (3/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Summon Totem Animal (3/day) & Totem Wild Shape", "name" => "Totem Wild Shape" }
    ]
  },
  {
    name: "Beastmaster",
    key: "beastmaster",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[climb handle_animal hide intimidate jump knowledge_nature listen move_silently ride spot survival swim],
    prerequisites: "Handle Animal 8 ranks, Survival 4 ranks, Skill Focus (Handle Animal)",
    description: "Commander of a pack of loyal animal companions, gaining an effective +3 druid level boost for companions and up to four companions simultaneously.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Animal Companion (+3 effective druid level) & Wild Empathy", "name" => "Animal Companion (+3 Druid Level)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Handle Animal +2 (Free Action)", "name" => "Handle Animal +2 (Free Action)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Speak with Animals (At Will)", "name" => "Speak with Animals" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Extra Animal Companion (2nd)", "name" => "Extra Animal Companion (2nd)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Handle Animal +4 (Swift Action)", "name" => "Handle Animal +4 (Swift Action)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Shared Wrath", "name" => "Shared Wrath" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Extra Animal Companion (3rd)", "name" => "Extra Animal Companion (3rd)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Handle Animal +6", "name" => "Handle Animal +6" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Beast Empathy", "name" => "Beast Empathy" },
      { "level" => 10, "stat" => "specAbil", "value" => "Extra Animal Companion (4th)", "name" => "Extra Animal Companion (4th)" }
    ]
  },
  {
    name: "Bloodhound",
    key: "bloodhound",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise bluff climb decipher_script diplomacy disguise escape_artist forgery
      gather_information hide intimidate jump knowledge_local listen move_silently
      open_lock ride search sense_motive spot survival swim use_rope
    ],
    prerequisites: "BAB +4, Gather Information 4 ranks, Move Silently 4 ranks, Survival 4 ranks, Track",
    description: "Relentless bounty hunter who designates a quarry ('Mark') to gain tracking, nonlethal combat, and movement bonuses until the target is captured.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Mark (1 quarry), Dead or Alive, & Swift Tracker", "name" => "Mark (1 Quarry) & Swift Tracker" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Ready and Waiting & Tenacious Pursuit", "name" => "Ready and Waiting & Tenacious Pursuit" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Hunter's Dedication (+4 Will vs Mark)", "name" => "Hunter's Dedication" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Bring 'Em Back Alive & Move Like the Wind", "name" => "Bring 'Em Back Alive & Move Like the Wind" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Mark (2 quarries) & Crippling Strike", "name" => "Mark (2 Quarries) & Crippling Strike" },
      { "level" => 6,  "stat" => "specAbil", "value" => "See Invisibility (vs Mark)", "name" => "See Invisibility (vs Mark)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Shielded Mind", "name" => "Shielded Mind" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Track the Trackless", "name" => "Track the Trackless" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Locate Creature (vs Mark)", "name" => "Locate Creature (vs Mark)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Mark (3 quarries) & Find the Path", "name" => "Mark (3 Quarries) & Find the Path" }
    ]
  },
  {
    name: "Daggerspell Mage",
    key: "daggerspell_mage",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      balance bluff climb concentration craft decipher_script disable_device
      escape_artist hide jump knowledge_arcana listen move_silently open_lock
      profession search sleight_of_hand spellcraft spot swim tumble use_magic_device
    ],
    prerequisites: "Concentration 8 ranks, Tumble 2 ranks, Two-Weapon Fighting, Weapon Focus (dagger), Sneak Attack +1d6, ability to cast 2nd-level arcane spells",
    description: "Dual-dagger spellsword (9/10 arcane spellcasting) who delivers touch spells through twin daggers, casts somatic spells while dual-wielding, and channels arcane energy into dagger flurries.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Daggercast", "name" => "Daggercast" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Invocation of the Knife", "name" => "Invocation of the Knife" },
      { "level" => 3,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Retain Enchantment", "name" => "Retain Enchantment" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Arcane Throw", "name" => "Arcane Throw" },
      { "level" => 6,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Double Daggercast", "name" => "Double Daggercast" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Quicken Daggercast (1/day)", "name" => "Quicken Daggercast" },
      { "level" => 9,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" },
      { "level" => 10, "stat" => "specAbil", "value" => "Daggerspell Flurry", "name" => "Daggerspell Flurry" }
    ]
  },
  {
    name: "Daggerspell Shaper",
    key: "daggerspell_shaper",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      balance climb concentration craft disable_device escape_artist handle_animal
      hide jump knowledge_nature listen move_silently open_lock profession
      search sleight_of_hand spot survival swim tumble
    ],
    prerequisites: "Concentration 8 ranks, Tumble 2 ranks, Two-Weapon Fighting, Weapon Focus (dagger), Sneak Attack +1d6, Wild Shape class feature",
    description: "Druid-rogue assassin (9/10 divine spellcasting) who merges twin magic daggers into their claws when wild shaping and stacks levels for Wild Shape.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Daggercast & Wild Shape Stack", "name" => "Daggercast & Wild Shape" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Dagger Claws", "name" => "Dagger Claws" },
      { "level" => 3,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Fast Wild Shape (Move Action)", "name" => "Fast Wild Shape" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Enhanced Wild Shape", "name" => "Enhanced Wild Shape" },
      { "level" => 6,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Double Daggercast", "name" => "Double Daggercast" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Quicken Daggercast (1/day)", "name" => "Quicken Daggercast" },
      { "level" => 9,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" },
      { "level" => 10, "stat" => "specAbil", "value" => "Daggerspell Flurry", "name" => "Daggerspell Flurry" }
    ]
  },
  {
    name: "Dread Pirate",
    key: "dread_pirate",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb diplomacy gather_information intimidate
      jump listen profession sense_motive spot swim tumble use_rope
    ],
    prerequisites: "BAB +4, Appraise 8 ranks, Profession (sailor) 8 ranks, Swim 4 ranks, Quick Draw, Two-Weapon Fighting, Weapon Finesse, own a ship worth at least 10,000 gp",
    description: "Infamous sea captain who chooses either the Dishonorable (Sneak Attack & Fearsome Reputation) or Honorable (Inspire Courage & Rally the Crew) path of piracy.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Two-Weapon Defense (Bonus Feat) & Seamanship +2", "name" => "Two-Weapon Defense & Seamanship +2" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Fearsome Reputation / Rally the Crew (+2)", "name" => "Fearsome Reputation / Rally the Crew" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Acrobatic Charge & Steady Stance", "name" => "Acrobatic Charge & Steady Stance" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Sneak Attack +1d6 / Inspire Courage +1", "name" => "Sneak Attack +1d6 / Inspire Courage +1" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Seamanship +4 & Wind at Your Back", "name" => "Seamanship +4 & Wind at Your Back" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Scourge of the Seas / Motivate", "name" => "Scourge of the Seas / Motivate" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Sneak Attack +2d6 / Inspire Courage +2", "name" => "Sneak Attack +2d6 / Inspire Courage +2" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Skill Mastery (Balance, Climb, Jump, Profession [sailor], Swim, Use Rope)", "name" => "Skill Mastery" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Seamanship +6 & Fight to the Death", "name" => "Seamanship +6 & Fight to the Death" },
      { "level" => 10, "stat" => "specAbil", "value" => "Sneak Attack +3d6 / Inspire Courage +3 & Pirate King", "name" => "Pirate King" }
    ]
  },
  {
    name: "Dungeon Delver",
    key: "dungeon_delver",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 8,
    class_skills: %w[
      appraise balance climb craft decipher_script disable_device escape_artist
      hide jump knowledge_dungeoneering listen move_silently open_lock
      profession search sense_motive spot survival swim tumble use_magic_device use_rope
    ],
    prerequisites: "Craft (trapmaking) 4 ranks, Disable Device 8 ranks, Knowledge (dungeoneering) 4 ranks, Open Lock 8 ranks, Search 8 ranks, Blind-Fight, Trapfinding",
    description: "Subterranean explorer who detects treasure and dangers instinctively, bypasses traps, gains Darkvision and Blindsense, and phases through stone.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Deep Survival, Darkvision 60 ft., & Trap Sense +1", "name" => "Deep Survival, Darkvision & Trap Sense +1" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Treasure Sense (30 ft.) & Stonecunning", "name" => "Treasure Sense & Stonecunning" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Augury (1/day) & Reduce Trap DC (-2)", "name" => "Augury & Reduce Trap DC" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Evasion & Trap Sense +2", "name" => "Evasion & Trap Sense +2" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Blindsense 30 ft.", "name" => "Blindsense 30 ft." },
      { "level" => 6,  "stat" => "specAbil", "value" => "Skill Mastery (Disable Device, Open Lock, Search)", "name" => "Skill Mastery" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Find the Path (1/day) & Trap Sense +3", "name" => "Find the Path & Trap Sense +3" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Improved Evasion", "name" => "Improved Evasion" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Phase Door (1/day)", "name" => "Phase Door (1/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Passwall (1/day) & Trap Sense +4", "name" => "Passwall & Trap Sense +4" }
    ]
  },
  {
    name: "Exemplar",
    key: "exemplar",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 8,
    class_skills: %w[
      appraise balance bluff climb concentration craft decipher_script diplomacy
      disable_device disguise escape_artist forgery gather_information handle_animal
      heal hide intimidate jump knowledge_arcana knowledge_dungeoneering
      knowledge_geography knowledge_history knowledge_local knowledge_nature
      knowledge_nobility knowledge_religion knowledge_planes listen move_silently
      open_lock perform profession ride search sense_motive sleight_of_hand
      spellcraft spot survival swim tumble use_magic_device use_rope
    ],
    prerequisites: "Any one skill at 13 ranks, two other skills at 6 ranks each, Skill Focus",
    description: "Paragon of mortal perfection who takes 10 on skills under pressure, lends skill bonuses to allies, and persuades foes through sheer virtuosity.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Skill Artistry (+4), Skill Mastery (1 + Int skills)", "name" => "Skill Artistry & Skill Mastery" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Lend Talent (half ranks to allies)", "name" => "Lend Talent" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Bonus Feat", "name" => "Bonus Feat" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Skill Artistry (2nd) & Sustaining Presence (+Cha to Fort)", "name" => "Skill Artistry (2nd) & Sustaining Presence" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Persuasive Performance", "name" => "Persuasive Performance" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Bonus Feat", "name" => "Bonus Feat" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Skill Artistry (3rd) & Intellectual Agility (+Int to Ref)", "name" => "Skill Artistry (3rd) & Intellectual Agility" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Lend Talent (full ranks to allies)", "name" => "Greater Lend Talent" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Bonus Feat", "name" => "Bonus Feat" },
      { "level" => 10, "stat" => "specAbil", "value" => "Skill Artistry (4th) & Perfection of Self (Outsider type)", "name" => "Perfection of Self" }
    ]
  },
  {
    name: "Fochlucan Lyrist",
    key: "fochlucan_lyrist",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "full",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb concentration craft decipher_script diplomacy
      disguise escape_artist gather_information handle_animal heal hide jump
      knowledge_arcana knowledge_geography knowledge_history knowledge_local
      knowledge_nature listen move_silently perform profession ride sense_motive
      sleight_of_hand speak_language spellcraft spot survival swim tumble use_magic_device
    ],
    prerequisites: "Any neutral alignment, Diplomacy 7 ranks, Gather Information 7 ranks, Knowledge (nature) 7 ranks, Perform (string instruments) 13 ranks, Sleight of Hand 7 ranks, Speak Druidic, Bardic Knowledge, Evasion, 1st-level arcane & divine spells",
    description: "Famed bard-druid-rogue minstrel with full BAB, 10/10 arcane AND 10/10 divine spellcasting progression, Bardic Music, Bardic Knowledge, and Unbound immunity to metal armor restrictions.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "10/10 Arcane & Divine Spellcasting, Bardic Knowledge, Bardic Music, & Unbound", "name" => "Dual Spellcasting, Bardic Music & Unbound" }
    ]
  },
  {
    name: "Ghost-Faced Killer",
    key: "ghost_faced_killer",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "full",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      balance bluff climb concentration disguise escape_artist hide intimidate
      jump listen move_silently search sense_motive spot swim tumble
    ],
    prerequisites: "BAB +5, Concentration 4 ranks, Hide 8 ranks, Intimidate 4 ranks, Move Silently 8 ranks, Improved Initiative, Power Attack, Sudden Strike +1d6 (or Sneak Attack +1d6)",
    description: "Masked supernatural assassin who turns incorporeal via Ghost Step, strikes with Sudden Strike, and stops foes' hearts with Frightful Attack.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Ghost Step (Invisibility 1/day) & Frightful Cleave", "name" => "Ghost Step & Frightful Cleave" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Sudden Strike +1d6", "name" => "Sudden Strike +1d6" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Frightful Attack (1/day)", "name" => "Frightful Attack (1/day)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Ghost Step (2/day)", "name" => "Ghost Step (2/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Sudden Strike +2d6", "name" => "Sudden Strike +2d6" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Ghost Step (Ethereal)", "name" => "Ghost Step (Ethereal)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Ghost Step (3/day) & Frightful Attack (2/day)", "name" => "Ghost Step (3/day) & Frightful Attack (2/day)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Sudden Strike +3d6", "name" => "Sudden Strike +3d6" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Ghost Sight", "name" => "Ghost Sight" },
      { "level" => 10, "stat" => "specAbil", "value" => "Ghost Step (4/day) & Frightful Attack (3/day)", "name" => "Ghost Step (4/day) & Frightful Attack (3/day)" }
    ]
  },
  {
    name: "Highland Stalker",
    key: "highland_stalker",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      balance climb craft handle_animal hide jump knowledge_geography
      knowledge_nature listen move_silently profession ride search spot survival swim
    ],
    prerequisites: "BAB +5, Climb 4 ranks, Knowledge (geography) 2 ranks, Survival 8 ranks, Track",
    description: "Alpine scout and mountain guerrilla who moves effortlessly over steep crags, stacks Skirmish damage, and strikes from higher ground.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Mountain Stride & Surefooted (+4 Balance/Climb)", "name" => "Mountain Stride & Surefooted" },
      { "level" => 2,  "stat" => "skirmish_dice", "type" => "untyped", "value" => 1, "name" => "Skirmish (+1d6)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Highland Camouflage", "name" => "Highland Camouflage" },
      { "level" => 4,  "stat" => "skirmish_ac", "type" => "competence", "value" => 1, "name" => "Skirmish (+1d6, +1 AC)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Swift Tracker", "name" => "Swift Tracker" },
      { "level" => 6,  "stat" => "skirmish_dice", "type" => "untyped", "value" => 1, "name" => "Skirmish (+2d6, +1 AC)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Death from Above (+2 attack/damage from higher ground)", "name" => "Death from Above" },
      { "level" => 8,  "stat" => "skirmish_ac", "type" => "competence", "value" => 1, "name" => "Skirmish (+2d6, +2 AC)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Hide in Plain Sight (Mountains/Hills)", "name" => "Hide in Plain Sight" },
      { "level" => 10, "stat" => "skirmish_dice", "type" => "untyped", "value" => 1, "name" => "Skirmish (+3d6, +2 AC)" }
    ]
  },
  {
    name: "Maester",
    key: "maester",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[appraise concentration craft knowledge_arcana open_lock profession spellcraft use_magic_device],
    prerequisites: "Gnome, Craft (any) 8 ranks, Spellcraft 8 ranks, any two item creation feats",
    description: "Gnome master artificer and arcane inventor (4/5 spellcasting) who crafts magic items at double speed and gains bonus item creation feats.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Quick Crafting (half creation time)", "name" => "Quick Crafting" },
      { "level" => 2, "stat" => "specAbil", "value" => "Bonus Item Creation Feat (2nd)", "name" => "Bonus Item Creation Feat (2nd)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Mastery of Identification (Identify at will)", "name" => "Mastery of Identification" },
      { "level" => 4, "stat" => "specAbil", "value" => "Bonus Item Creation Feat (4th)", "name" => "Bonus Item Creation Feat (4th)" },
      { "level" => 5, "stat" => "specAbil", "value" => "Double Wand Wielder (Bonus Feat)", "name" => "Double Wand Wielder" }
    ]
  },
  {
    name: "Master of Many Forms",
    key: "master_of_many_forms",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[climb concentration craft diplomacy disguise handle_animal hide jump knowledge_nature listen move_silently spot survival swim],
    prerequisites: "Alertness, Endurance, Wild Shape class feature",
    description: "Ultimate shapeshifter who expands Wild Shape to Humanoids, Giants, Monstrous Humanoids, Fey, Vermin, Aberrations, Oozes, Dragons, and Extraordinary abilities.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Shifter's Speech & Improved Wild Shape (Humanoid)", "name" => "Shifter's Speech & Wild Shape (Humanoid)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Improved Wild Shape (Giant, Large)", "name" => "Wild Shape (Giant, Large)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Fast Wild Shape (Move Action) & Wild Shape (Monstrous Humanoid)", "name" => "Fast Wild Shape & Monstrous Humanoid" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Improved Wild Shape (Fey, Tiny)", "name" => "Wild Shape (Fey, Tiny)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Improved Wild Shape (Vermin)", "name" => "Wild Shape (Vermin)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Improved Wild Shape (Aberration, Huge)", "name" => "Wild Shape (Aberration, Huge)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Extraordinary Wild Shape", "name" => "Extraordinary Wild Shape" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Improved Wild Shape (Ooze, Diminutive)", "name" => "Wild Shape (Ooze, Diminutive)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Improved Wild Shape (Dragon, Gargantuan)", "name" => "Wild Shape (Dragon, Gargantuan)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Evershifting Form (Shapechanger subtype, ageless)", "name" => "Evershifting Form" }
    ]
  },
  {
    name: "Shadowbane Inquisitor",
    key: "shadowbane_inquisitor",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      bluff climb concentration craft diplomacy gather_information heal hide
      intimidate jump knowledge_local knowledge_religion listen move_silently
      profession ride search sense_motive spot swim
    ],
    prerequisites: "Lawful Good, BAB +5, Gather Information 4 ranks, Sense Motive 4 ranks, Smite Evil, Sneak Attack +1d6, member of the Order of Illumination",
    description: "Paladin-rogue zealot who roots out corruption with Pierce Shadows, Merciless Purity, Searing Light, and stacked Smite Evil and Sneak Attack.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Absolute Conviction & Pierce Shadows", "name" => "Absolute Conviction & Pierce Shadows" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Smite (+1/day)", "name" => "Smite (+1/day)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Merciless Purity", "name" => "Merciless Purity" },
      { "level" => 4,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Searing Light (1/day)", "name" => "Searing Light (1/day)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Righteous Fervor", "name" => "Righteous Fervor" },
      { "level" => 7,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Smite (+2/day)", "name" => "Smite (+2/day)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Searing Light (2/day)", "name" => "Searing Light (2/day)" },
      { "level" => 10, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" }
    ]
  },
  {
    name: "Shadowbane Stalker",
    key: "shadowbane_stalker",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      bluff climb concentration craft diplomacy gather_information heal hide
      intimidate jump knowledge_local knowledge_religion listen move_silently
      open_lock profession search sense_motive spot swim
    ],
    prerequisites: "Lawful Good, Gather Information 4 ranks, Sense Motive 4 ranks, ability to cast 1st-level divine spells, Sneak Attack +1d6, member of the Order of Illumination",
    description: "Cleric-rogue investigator (8/10 divine spellcasting) who channels Turn Undead uses to boost Stealth, Perception, and Sacred Stealth strikes.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Detect Subterfuge & Sacred Stealth", "name" => "Detect Subterfuge & Sacred Stealth" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Discover Subterfuge (+2 Gather Info/Search/Sense Motive)", "name" => "Discover Subterfuge +2" },
      { "level" => 3,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Sacred Defense", "name" => "Sacred Defense" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Discover Subterfuge +4", "name" => "Discover Subterfuge +4" },
      { "level" => 6,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Sacred Strike (+1d6 vs evil/chaotic)", "name" => "Sacred Strike" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Discover Subterfuge +6", "name" => "Discover Subterfuge +6" },
      { "level" => 9,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" },
      { "level" => 10, "stat" => "specAbil", "value" => "Righteous Aura", "name" => "Righteous Aura" }
    ]
  },
  {
    name: "Spymaster",
    key: "spymaster",
    category: "Prestige",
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
      sense_motive sleight_of_hand speak_language spot swim tumble use_magic_device use_rope
    ],
    prerequisites: "Bluff 8 ranks, Diplomacy 4 ranks, Disguise 8 ranks, Gather Information 4 ranks, Sense Motive 4 ranks, Skill Focus (Bluff)",
    description: "Master of deep-cover espionage who maintains unbreakable Cover Identities, fools divinations with Undetectable Alignment, and strikes with Sneak Attack.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Cover Identity (1st) & Undetectable Alignment", "name" => "Cover Identity (1st) & Undetectable Alignment" },
      { "level" => 2, "stat" => "specAbil", "value" => "Quick Change & Scrying Defense (+4 Will)", "name" => "Quick Change & Scrying Defense" },
      { "level" => 3, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 4, "stat" => "specAbil", "value" => "Cover Identity (2nd) & Slippery Mind", "name" => "Cover Identity (2nd) & Slippery Mind" },
      { "level" => 5, "stat" => "specAbil", "value" => "Deep Cover (immune to mind-reading/alignment detection)", "name" => "Deep Cover" },
      { "level" => 6, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 7, "stat" => "specAbil", "value" => "Cover Identity (3rd) & Dispel Scrying", "name" => "Cover Identity (3rd) & Dispel Scrying" }
    ]
  },
  {
    name: "Streetfighter",
    key: "streetfighter",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[balance bluff climb escape_artist gather_information hide intimidate jump knowledge_local listen move_silently sense_motive sleight_of_hand spot tumble],
    prerequisites: "BAB +5, Gather Information 4 ranks, Intimidate 4 ranks, Knowledge (local) 4 ranks, Dodge, Improved Unarmed Strike (or Power Attack)",
    description: "Back-alley brawler who excels in urban ambushes, dodges in crowds, fights dirty with Streetwise strikes, and refuses to go down.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Always Ready (+1 Init, draw hidden weapon as free action)", "name" => "Always Ready +1" },
      { "level" => 2, "stat" => "specAbil", "value" => "Streetwise (+1d6 situational damage)", "name" => "Streetwise +1d6" },
      { "level" => 3, "stat" => "specAbil", "value" => "Stand Tough (1/day)", "name" => "Stand Tough (1/day)" },
      { "level" => 4, "stat" => "specAbil", "value" => "Always Ready (+2 Init) & Streetwise (+2d6)", "name" => "Always Ready +2 & Streetwise +2d6" },
      { "level" => 5, "stat" => "specAbil", "value" => "Stand Tough (2/day) & Slippery", "name" => "Stand Tough (2/day) & Slippery" }
    ]
  },
  {
    name: "Tempest",
    key: "tempest",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[balance climb craft intimidate jump ride swim tumble],
    prerequisites: "BAB +6, Dodge, Improved Two-Weapon Fighting, Mobility, Spring Attack, Two-Weapon Fighting",
    description: "Whirlwind dual-wielder who eliminates two-weapon attack penalties, gains Two-Weapon Defense bonuses, and executes Two-Weapon Spring Attacks.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Tempest Defense +1 (AC while dual-wielding)", "name" => "Tempest Defense +1" },
      { "level" => 2, "stat" => "specAbil", "value" => "Ambidexterity (-1 two-weapon attack penalty)", "name" => "Ambidexterity (-1 Penalty)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Tempest Defense +2 & Two-Weapon Versatility", "name" => "Tempest Defense +2 & Two-Weapon Versatility" },
      { "level" => 4, "stat" => "specAbil", "value" => "Ambidexterity (0 two-weapon attack penalty)", "name" => "Ambidexterity (0 Penalty)" },
      { "level" => 5, "stat" => "specAbil", "value" => "Tempest Defense +3 & Two-Weapon Spring Attack", "name" => "Tempest Defense +3 & Two-Weapon Spring Attack" }
    ]
  },
  {
    name: "Thief-Acrobat",
    key: "thief_acrobat",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb craft disable_device disguise escape_artist
      hide jump listen move_silently open_lock perform profession search
      sleight_of_hand spot swim tumble use_magic_device use_rope
    ],
    prerequisites: "Balance 8 ranks, Climb 8 ranks, Jump 8 ranks, Tumble 8 ranks, Evasion",
    description: "Rooftop daredevil who stands up as a free action, keeps full Dex to AC while climbing or balancing, reduces fall damage, and bounces off walls.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Fast Acrobatics, Kip Up, & Steady Stance", "name" => "Fast Acrobatics, Kip Up & Steady Stance" },
      { "level" => 2, "stat" => "specAbil", "value" => "Agile Fighting (+1 dodge AC / +2 fighting defensively) & Slow Fall 20 ft.", "name" => "Agile Fighting +1 & Slow Fall 20 ft." },
      { "level" => 3, "stat" => "specAbil", "value" => "Acrobatic Charge & Defensive Roll", "name" => "Acrobatic Charge & Defensive Roll" },
      { "level" => 4, "stat" => "specAbil", "value" => "Agile Fighting +2 & Slow Fall 30 ft.", "name" => "Agile Fighting +2 & Slow Fall 30 ft." },
      { "level" => 5, "stat" => "specAbil", "value" => "Skill Mastery (Balance, Climb, Jump, Tumble) & Improved Evasion", "name" => "Skill Mastery & Improved Evasion" }
    ]
  },
  {
    name: "Vigilante",
    key: "vigilante",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      bluff climb diplomacy disable_device disguise escape_artist forgery
      gather_information hide intimidate jump knowledge_local listen
      move_silently open_lock search sense_motive sleight_of_hand spot swim tumble use_rope
    ],
    prerequisites: "Any non-evil alignment, Disguise 4 ranks, Gather Information 6 ranks, Hide 6 ranks, Knowledge (local) 6 ranks, Move Silently 6 ranks, Search 4 ranks, Sense Motive 4 ranks, Alertness",
    description: "Masked urban avenger (4-level bardic-style arcane spellcasting) who hunts criminals with Detect Evil, Streetwise networks, Quick Hide, and Smite Evil.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Detect Evil & Streetwise (+2 Gather Info/Intimidate/Knowledge [local])", "name" => "Detect Evil & Streetwise +2" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Quick Hide", "name" => "Quick Hide" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Speak with Dead (1/day)", "name" => "Speak with Dead (1/day)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Smite Evil (1/day) & Streetwise +4", "name" => "Smite Evil (1/day) & Streetwise +4" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Quick Search", "name" => "Quick Search" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Dimensional Anchor (1/day)", "name" => "Dimensional Anchor (1/day)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Mettle & Streetwise +6", "name" => "Mettle & Streetwise +6" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Smite Evil (2/day)", "name" => "Smite Evil (2/day)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Seeming (1/day)", "name" => "Seeming (1/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Tireless & Streetwise +8", "name" => "Tireless & Streetwise +8" }
    ]
  },
  {
    name: "Virtuoso",
    key: "virtuoso",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb concentration craft diplomacy disguise
      escape_artist gather_information hide jump knowledge_arcana knowledge_history
      knowledge_local knowledge_nobility listen move_silently perform profession
      sense_motive sleight_of_hand spellcraft spot swim tumble use_magic_device
    ],
    prerequisites: "Diplomacy 6 ranks, Intimidate 6 ranks (or Bluff 6 ranks), Perform (any) 10 ranks, ability to cast 0-level arcane spells",
    description: "Sublime stage performer (9/10 arcane spellcasting) who advances Bardic Music and unlocks unique Virtuoso Performances like Sustaining Song, Jarring Song, and Song of Fury.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Bardic Music Stack & Virtuoso Performance (Persuasive Song)", "name" => "Virtuoso Performance (Persuasive Song)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Sustaining Song (allies fight while disabled/dying)", "name" => "Sustaining Song" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Calumny", "name" => "Calumny" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Jarring Song (Concentration check DC = Perform to cast)", "name" => "Jarring Song" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Sharp Note (+1 crit threat range for allies)", "name" => "Sharp Note" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Mindbending Melody (Dominate Person)", "name" => "Mindbending Melody" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Magical Melody (+1 CL to allies)", "name" => "Magical Melody" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Song of Fury (allies enter barbarian rage)", "name" => "Song of Fury" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Revealing Melody (True Seeing)", "name" => "Revealing Melody" },
      { "level" => 10, "stat" => "specAbil", "value" => "Performance Mastery (activate as swift action)", "name" => "Performance Mastery" }
    ]
  }
]

CharacterClassSeeder.seed_book("Complete Adventurer", complete_adventurer_classes)
