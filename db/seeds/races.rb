# db/seeds/races.rb
puts "Seeding D&D 3.5e Races..."

races_by_source = {
  "Player's Handbook" => [
    {
      name: "Human",
      key: "human",
      creature_type: "Humanoid (Human)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Any",
      level_adjustment: 0,
      languages: [ "Common" ],
      bonus_languages: "Any (other than secret languages, such as Druidic)",
      description: "Versatile and adaptable, humans gain 1 extra feat at 1st level and 4 extra skill points at 1st level (plus 1 extra skill point at each additional level).",
      modifiers: [
        { "stat" => "specAbil", "type" => "racial", "value" => "Bonus Feat (1st Level)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "+1 Skill Point/Level (+4 at 1st)" }
      ]
    },
    {
      name: "Dwarf",
      key: "dwarf",
      creature_type: "Humanoid (Dwarf)",
      size: "Medium",
      base_speed: 20,
      favored_class: "Fighter",
      level_adjustment: 0,
      languages: [ "Common", "Dwarven" ],
      bonus_languages: "Giant, Gnome, Goblin, Orc, Terran, Undercommon",
      description: "Stout and resilient subterranean folk (+2 Con, -2 Cha) with Darkvision 60 ft., Stonecunning, weapon familiarity, stability, and full 20 ft. speed even in medium or heavy armor/encumbrance.",
      modifiers: [
        { "stat" => "constitution", "type" => "racial", "value" => 2 },
        { "stat" => "charisma", "type" => "racial", "value" => -2 },
        { "stat" => "ignore_encumbrance_speed", "type" => "racial", "value" => 1 },
        { "stat" => "appraise", "type" => "racial", "value" => 2 },
        { "stat" => "craft", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Darkvision 60 ft." },
        { "stat" => "specAbil", "type" => "racial", "value" => "Stonecunning (+2 Search stonework)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Stability (+4 vs Bull Rush/Trip)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "+2 Saves vs Poison, Spells & Spell-Like Effects" },
        { "stat" => "specAbil", "type" => "racial", "value" => "+1 Attack vs Orcs/Goblinoids, +4 Dodge AC vs Giants" }
      ]
    },
    {
      name: "Elf",
      key: "elf",
      creature_type: "Humanoid (Elf)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Wizard",
      level_adjustment: 0,
      languages: [ "Common", "Elven" ],
      bonus_languages: "Draconic, Gnoll, Gnome, Goblin, Orc, Sylvan",
      description: "Graceful and keen-sensed (+2 Dex, -2 Con) with Low-Light Vision, immunity to magic sleep, +2 saves vs enchantment, +2 Listen/Search/Spot, and martial weapon proficiencies.",
      modifiers: [
        { "stat" => "dexterity", "type" => "racial", "value" => 2 },
        { "stat" => "constitution", "type" => "racial", "value" => -2 },
        { "stat" => "listen", "type" => "racial", "value" => 2 },
        { "stat" => "search", "type" => "racial", "value" => 2 },
        { "stat" => "spot", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Low-Light Vision" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Immunity to Sleep, +2 Saves vs Enchantment" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Automatic Search check within 5 ft. of secret doors" }
      ]
    },
    {
      name: "Gnome",
      key: "gnome",
      creature_type: "Humanoid (Gnome)",
      size: "Small",
      base_speed: 20,
      favored_class: "Bard",
      level_adjustment: 0,
      languages: [ "Common", "Gnome" ],
      bonus_languages: "Draconic, Dwarven, Elven, Giant, Goblin, Orc",
      description: "Small, inquisitive illusionists and tinkerers (+2 Con, -2 Str) with Low-Light Vision, +2 Listen/Craft (alchemy), +1 Illusion save DC, and innate gnome spell-like abilities.",
      modifiers: [
        { "stat" => "constitution", "type" => "racial", "value" => 2 },
        { "stat" => "strength", "type" => "racial", "value" => -2 },
        { "stat" => "listen", "type" => "racial", "value" => 2 },
        { "stat" => "craft", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Low-Light Vision" },
        { "stat" => "specAbil", "type" => "racial", "value" => "+2 Saves vs Illusions, +1 Illusion DC" },
        { "stat" => "specAbil", "type" => "racial", "value" => "+1 Attack vs Kobolds/Goblinoids, +4 Dodge AC vs Giants" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Speak with Animals (burrowing, 1/day), Spell-Like Abilities (Cha 10+)" }
      ]
    },
    {
      name: "Half-Elf",
      key: "half_elf",
      creature_type: "Humanoid (Elf)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Any",
      level_adjustment: 0,
      languages: [ "Common", "Elven" ],
      bonus_languages: "Any (other than secret languages, such as Druidic)",
      description: "Bridging human adaptability and elven grace, half-elves gain Low-Light Vision, immunity to magic sleep, +2 saves vs enchantment, +1 Listen/Search/Spot, and +2 Diplomacy/Gather Information.",
      modifiers: [
        { "stat" => "listen", "type" => "racial", "value" => 1 },
        { "stat" => "search", "type" => "racial", "value" => 1 },
        { "stat" => "spot", "type" => "racial", "value" => 1 },
        { "stat" => "diplomacy", "type" => "racial", "value" => 2 },
        { "stat" => "gather_information", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Low-Light Vision" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Elven Blood, Immunity to Sleep, +2 Saves vs Enchantment" }
      ]
    },
    {
      name: "Half-Orc",
      key: "half_orc",
      creature_type: "Humanoid (Orc)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Barbarian",
      level_adjustment: 0,
      languages: [ "Common", "Orc" ],
      bonus_languages: "Draconic, Giant, Gnoll, Goblin, Abyssal",
      description: "Fierce and powerful (+2 Str, -2 Int, -2 Cha) with Darkvision 60 ft. and Orc Blood.",
      modifiers: [
        { "stat" => "strength", "type" => "racial", "value" => 2 },
        { "stat" => "intelligence", "type" => "racial", "value" => -2 },
        { "stat" => "charisma", "type" => "racial", "value" => -2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Darkvision 60 ft." },
        { "stat" => "specAbil", "type" => "racial", "value" => "Orc Blood" }
      ]
    },
    {
      name: "Halfling",
      key: "halfling",
      creature_type: "Humanoid (Halfling)",
      size: "Small",
      base_speed: 20,
      favored_class: "Rogue",
      level_adjustment: 0,
      languages: [ "Common", "Halfling" ],
      bonus_languages: "Dwarven, Elven, Gnome, Goblin, Orc",
      description: "Small, nimble, and lucky (+2 Dex, -2 Str) with +1 racial bonus on all saving throws, +2 morale bonus vs fear, +2 Climb/Jump/Listen/Move Silently, and +1 attack with thrown weapons and slings.",
      modifiers: [
        { "stat" => "dexterity", "type" => "racial", "value" => 2 },
        { "stat" => "strength", "type" => "racial", "value" => -2 },
        { "stat" => "fortitude", "type" => "racial", "value" => 1 },
        { "stat" => "reflex", "type" => "racial", "value" => 1 },
        { "stat" => "will", "type" => "racial", "value" => 1 },
        { "stat" => "climb", "type" => "racial", "value" => 2 },
        { "stat" => "jump", "type" => "racial", "value" => 2 },
        { "stat" => "listen", "type" => "racial", "value" => 2 },
        { "stat" => "move_silently", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "+2 Morale Bonus on Saves vs Fear" },
        { "stat" => "specAbil", "type" => "racial", "value" => "+1 Racial Attack with Thrown Weapons & Slings" }
      ]
    }
  ],
  "Monster Manual" => [
    {
      name: "Aasimar",
      key: "aasimar",
      creature_type: "Outsider (Native)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Paladin",
      level_adjustment: 1,
      languages: [ "Common", "Celestial" ],
      bonus_languages: "Draconic, Dwarven, Elven, Gnome, Halfling, Sylvan",
      description: "Planetouched humans with celestial heritage (+2 Wis, +2 Cha), Darkvision 60 ft., energy resistances, and daylight spell-like ability.",
      modifiers: [
        { "stat" => "wisdom", "type" => "racial", "value" => 2 },
        { "stat" => "charisma", "type" => "racial", "value" => 2 },
        { "stat" => "spot", "type" => "racial", "value" => 2 },
        { "stat" => "listen", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Darkvision 60 ft." },
        { "stat" => "specAbil", "type" => "racial", "value" => "Resistance to Acid 5, Cold 5, Electricity 5" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Daylight (1/day)" }
      ]
    },
    {
      name: "Tiefling",
      key: "tiefling",
      creature_type: "Outsider (Native)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Rogue",
      level_adjustment: 1,
      languages: [ "Common", "Infernal" ],
      bonus_languages: "Abyssal, Draconic, Dwarven, Elven, Gnome, Goblin, Halfling, Orc",
      description: "Planetouched humans with fiendish blood (+2 Dex, +2 Int, -2 Cha), Darkvision 60 ft., energy resistances, and darkness spell-like ability.",
      modifiers: [
        { "stat" => "dexterity", "type" => "racial", "value" => 2 },
        { "stat" => "intelligence", "type" => "racial", "value" => 2 },
        { "stat" => "charisma", "type" => "racial", "value" => -2 },
        { "stat" => "bluff", "type" => "racial", "value" => 2 },
        { "stat" => "hide", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Darkvision 60 ft." },
        { "stat" => "specAbil", "type" => "racial", "value" => "Resistance to Cold 5, Electricity 5, Fire 5" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Darkness (1/day)" }
      ]
    },
    {
      name: "Drow",
      key: "drow",
      creature_type: "Humanoid (Elf)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Wizard (Male) / Cleric (Female)",
      level_adjustment: 2,
      languages: [ "Common", "Elven", "Undercommon" ],
      bonus_languages: "Abyssal, Aquan, Draconic, Drow Sign Language, Gnome, Goblin",
      description: "Subterranean dark elves (+2 Dex, +2 Int, +2 Cha, -2 Con) with Darkvision 120 ft., Spell Resistance, spell-like abilities, and light blindness.",
      modifiers: [
        { "stat" => "dexterity", "type" => "racial", "value" => 2 },
        { "stat" => "intelligence", "type" => "racial", "value" => 2 },
        { "stat" => "charisma", "type" => "racial", "value" => 2 },
        { "stat" => "constitution", "type" => "racial", "value" => -2 },
        { "stat" => "listen", "type" => "racial", "value" => 2 },
        { "stat" => "search", "type" => "racial", "value" => 2 },
        { "stat" => "spot", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Darkvision 120 ft." },
        { "stat" => "specAbil", "type" => "racial", "value" => "Spell Resistance 11 + Class Levels" },
        { "stat" => "specAbil", "type" => "racial", "value" => "+2 Will Saves vs Spells/Spell-Like Abilities" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Light Blindness" }
      ]
    },
    {
      name: "Kobold",
      key: "kobold",
      creature_type: "Humanoid (Reptilian)",
      size: "Small",
      base_speed: 30,
      favored_class: "Sorcerer",
      level_adjustment: 0,
      languages: [ "Draconic" ],
      bonus_languages: "Common, Undercommon",
      description: "Small, cunning reptilian humanoids (+2 Dex, -4 Str, -2 Con) with Darkvision 60 ft., +1 natural armor, and trapmaking skills.",
      modifiers: [
        { "stat" => "dexterity", "type" => "racial", "value" => 2 },
        { "stat" => "strength", "type" => "racial", "value" => -4 },
        { "stat" => "constitution", "type" => "racial", "value" => -2 },
        { "stat" => "natural_armor", "type" => "racial", "value" => 1 },
        { "stat" => "craft", "type" => "racial", "value" => 2 },
        { "stat" => "profession", "type" => "racial", "value" => 2 },
        { "stat" => "search", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Darkvision 60 ft." },
        { "stat" => "specAbil", "type" => "racial", "value" => "Light Sensitivity" }
      ]
    },
    {
      name: "Goblin",
      key: "goblin",
      creature_type: "Humanoid (Goblinoid)",
      size: "Small",
      base_speed: 30,
      favored_class: "Rogue",
      level_adjustment: 0,
      languages: [ "Common", "Goblin" ],
      bonus_languages: "Draconic, Elven, Giant, Gnoll, Orc",
      description: "Small, sneaky goblinoids (+2 Dex, -2 Str, -2 Cha) with Darkvision 60 ft., fast 30 ft. speed for their size, and +4 Move Silently and Ride.",
      modifiers: [
        { "stat" => "dexterity", "type" => "racial", "value" => 2 },
        { "stat" => "strength", "type" => "racial", "value" => -2 },
        { "stat" => "charisma", "type" => "racial", "value" => -2 },
        { "stat" => "move_silently", "type" => "racial", "value" => 4 },
        { "stat" => "ride", "type" => "racial", "value" => 4 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Darkvision 60 ft." }
      ]
    },
    {
      name: "Orc",
      key: "orc",
      creature_type: "Humanoid (Orc)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Barbarian",
      level_adjustment: 0,
      languages: [ "Common", "Orc" ],
      bonus_languages: "Dwarven, Giant, Gnoll, Goblin, Undercommon",
      description: "Brutally strong tribal warriors (+4 Str, -2 Int, -2 Wis, -2 Cha) with Darkvision 60 ft. and light sensitivity.",
      modifiers: [
        { "stat" => "strength", "type" => "racial", "value" => 4 },
        { "stat" => "intelligence", "type" => "racial", "value" => -2 },
        { "stat" => "wisdom", "type" => "racial", "value" => -2 },
        { "stat" => "charisma", "type" => "racial", "value" => -2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Darkvision 60 ft." },
        { "stat" => "specAbil", "type" => "racial", "value" => "Light Sensitivity" }
      ]
    }
  ],

  "Expanded Psionics Handbook" => [
    {
      name: "Elan",
      key: "elan",
      creature_type: "Aberration",
      size: "Medium",
      base_speed: 30,
      favored_class: "Psion",
      level_adjustment: 0,
      languages: [ "Common" ],
      bonus_languages: "Any (other than secret languages, such as Druidic)",
      description: "Psionically remade humans (-2 Cha) who are naturally psionic (+2 PP) and can spend power points to boost saves, reduce damage, or sustain themselves without food/water.",
      modifiers: [
        { "stat" => "charisma", "type" => "racial", "value" => -2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Naturally Psionic (+2 Power Points)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Resistance (Su): Spend 1 PP for +4 racial bonus on saves" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Resilience (Su): Spend 1 PP to reduce damage by 2" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Repletion (Su): Spend 1 PP to sustain without food/water for 24h" }
      ]
    },
    {
      name: "Half-Giant",
      key: "half_giant",
      creature_type: "Giant",
      size: "Medium",
      base_speed: 30,
      favored_class: "Psychic Warrior",
      level_adjustment: 1,
      languages: [ "Common" ],
      bonus_languages: "Draconic, Giant, Gnoll, Ignan",
      description: "Towering desert dwellers (+2 Str, +2 Con, -2 Dex) with Powerful Build, Low-Light Vision, fire acclimation, and stomp psi-like ability.",
      modifiers: [
        { "stat" => "strength", "type" => "racial", "value" => 2 },
        { "stat" => "constitution", "type" => "racial", "value" => 2 },
        { "stat" => "dexterity", "type" => "racial", "value" => -2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Powerful Build (counts as Large when advantageous)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Naturally Psionic (+2 Power Points)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Fire Acclimated (+2 saves vs fire spells/effects)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Stomp (1/day, psi-like ability)" }
      ]
    },
    {
      name: "Xeph",
      key: "xeph",
      creature_type: "Humanoid (Xeph)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Soulknife",
      level_adjustment: 0,
      languages: [ "Common", "Xeph" ],
      bonus_languages: "Draconic, Elven, Gnoll, Halfling, Sylvan",
      description: "Agile, energetic humanoids (+2 Dex, -2 Str) with Darkvision 60 ft., +1 saves vs spells/powers, and a supernatural Burst of speed.",
      modifiers: [
        { "stat" => "dexterity", "type" => "racial", "value" => 2 },
        { "stat" => "strength", "type" => "racial", "value" => -2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Darkvision 60 ft." },
        { "stat" => "specAbil", "type" => "racial", "value" => "Naturally Psionic (+1 Power Point)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "+1 Racial Bonus on Saves vs Powers, Spells, and Spell-Like Effects" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Burst (Su): +10 ft. to +30 ft. speed for 3 rounds (3/day)" }
      ]
    }
  ],
  "Races of Stone" => [
    {
      name: "Goliath",
      key: "goliath",
      creature_type: "Monstrous Humanoid",
      size: "Medium",
      base_speed: 30,
      favored_class: "Barbarian",
      level_adjustment: 1,
      languages: [ "Common", "Gol-Kaa" ],
      bonus_languages: "Dwarven, Giant, Gnoll, Terran",
      description: "Competitive mountain-dwelling nomads (+4 Str, +2 Con, -2 Dex) with Powerful Build, mountain movement, and acclimation to high altitudes.",
      modifiers: [
        { "stat" => "strength", "type" => "racial", "value" => 4 },
        { "stat" => "constitution", "type" => "racial", "value" => 2 },
        { "stat" => "dexterity", "type" => "racial", "value" => -2 },
        { "stat" => "sense_motive", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Powerful Build (counts as Large when advantageous)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Mountain Movement (standing jumps as running, fast slope climbing)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Acclimated (no altitude fatigue)" }
      ]
    },
    {
      name: "Whisper Gnome",
      key: "whisper_gnome",
      creature_type: "Humanoid (Gnome)",
      size: "Small",
      base_speed: 30,
      favored_class: "Rogue",
      level_adjustment: 0,
      languages: [ "Common", "Gnome" ],
      bonus_languages: "Draconic, Dwarven, Elven, Giant, Goblin, Orc",
      description: "Stealthy, serious gnome subrace (+2 Dex, +2 Con, -2 Str, -2 Cha) with 30 ft. base speed, Darkvision 60 ft., Low-Light Vision, +4 Hide/Move Silently, and silence spell-like ability.",
      modifiers: [
        { "stat" => "dexterity", "type" => "racial", "value" => 2 },
        { "stat" => "constitution", "type" => "racial", "value" => 2 },
        { "stat" => "strength", "type" => "racial", "value" => -2 },
        { "stat" => "charisma", "type" => "racial", "value" => -2 },
        { "stat" => "hide", "type" => "racial", "value" => 4 },
        { "stat" => "move_silently", "type" => "racial", "value" => 4 },
        { "stat" => "listen", "type" => "racial", "value" => 2 },
        { "stat" => "spot", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Darkvision 60 ft. & Low-Light Vision" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Silence (1/day), Ghost Sound, Mage Hand, Message (1/day)" }
      ]
    }
  ],

  "Races of the Wild" => [
    {
      name: "Raptoran",
      key: "raptoran",
      creature_type: "Humanoid (Raptoran)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Cleric",
      level_adjustment: 0,
      languages: [ "Common", "Tuilvilanu" ],
      bonus_languages: "Auran, Draconic, Elven, Gnome, Goblin, Sylvan",
      description: "Winged mountain humanoids with gliding capabilities that mature into true flight (40 ft., average) as they gain Hit Dice, plus +10 Spot and +2 Climb.",
      modifiers: [
        { "stat" => "climb", "type" => "racial", "value" => 2 },
        { "stat" => "spot", "type" => "racial", "value" => 10 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Low-Light Vision" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Gliding (40 ft. forward per 5 ft. drop); True Flight at 5 HD (10 HD unlimited)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Weapon Familiarity (Footbow)" }
      ]
    },
    {
      name: "Catfolk",
      key: "catfolk",
      creature_type: "Humanoid (Catfolk)",
      size: "Medium",
      base_speed: 40,
      favored_class: "Ranger",
      level_adjustment: 1,
      languages: [ "Common", "Feline" ],
      bonus_languages: "Draconic, Gnoll, Halfling, Sylvan",
      description: "Feline hunters (+4 Dex, +2 Cha) with 40 ft. base speed, Low-Light Vision, +1 natural armor, and +2 Listen and Move Silently.",
      modifiers: [
        { "stat" => "dexterity", "type" => "racial", "value" => 4 },
        { "stat" => "charisma", "type" => "racial", "value" => 2 },
        { "stat" => "natural_armor", "type" => "racial", "value" => 1 },
        { "stat" => "listen", "type" => "racial", "value" => 2 },
        { "stat" => "move_silently", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Low-Light Vision" }
      ]
    }
  ],

  "Races of Destiny" => [
    {
      name: "Illumian",
      key: "illumian",
      creature_type: "Humanoid (Human)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Any",
      level_adjustment: 0,
      languages: [ "Common", "Illumian" ],
      bonus_languages: "Any (other than secret languages, such as Druidic)",
      description: "Luminous scholars of language surrounded by glowing sigils that grant bonuses to skills, caster level, and saving throws.",
      modifiers: [
        { "stat" => "specAbil", "type" => "racial", "value" => "Luminous Sigils (2 sigils grant passive bonuses; Power Words at 2nd level)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Glyphic Resonance (+2 saves vs glyph, rune, sigil, and symbol spells)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Human Blood & Superior Literacy" }
      ]
    }
  ],

  "Races of the Dragon" => [
    {
      name: "Spellscale",
      key: "spellscale",
      creature_type: "Humanoid (Dragonblood)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Sorcerer",
      level_adjustment: 0,
      languages: [ "Common", "Draconic" ],
      bonus_languages: "Any (other than secret languages, such as Druidic)",
      description: "Artistic, draconic-blooded humanoids (+2 Cha, -2 Con) with Low-Light Vision and daily Blood Quickening meditations that grant metamagic-like benefits.",
      modifiers: [
        { "stat" => "charisma", "type" => "racial", "value" => 2 },
        { "stat" => "constitution", "type" => "racial", "value" => -2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Low-Light Vision & Dragonblood Subtype" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Blood Quickening (daily meditation for spellcasting/skill boons)" }
      ]
    }
  ],
  "Eberron Campaign Setting" => [
    {
      name: "Warforged",
      key: "warforged",
      creature_type: "Construct (Living Construct)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Fighter",
      level_adjustment: 0,
      languages: [ "Common" ],
      bonus_languages: "None",
      description: "Sentient constructs forged for war (+2 Con, -2 Wis, -2 Cha) with composite plating (+2 armor bonus), slam attack, light fortification, and construct immunities.",
      modifiers: [
        { "stat" => "constitution", "type" => "racial", "value" => 2 },
        { "stat" => "wisdom", "type" => "racial", "value" => -2 },
        { "stat" => "charisma", "type" => "racial", "value" => -2 },
        { "stat" => "armor_bonus", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Living Construct Traits (immune to poison, sleep, paralysis, disease, nausea, fatigue, exhaustion)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Light Fortification (25% chance to negate critical hits/sneak attacks)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Natural Weapon: Slam (1d4)" }
      ]
    },
    {
      name: "Changeling",
      key: "changeling",
      creature_type: "Humanoid (Shapechanger)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Rogue",
      level_adjustment: 0,
      languages: [ "Common" ],
      bonus_languages: "Auran, Dwarven, Elven, Giant, Gnome, Halfling, Terran",
      description: "Doppelganger-descended shapeshifters with Minor Change Shape (at-will disguise self), +2 saves vs sleep/charm, and +2 Bluff, Intimidate, and Sense Motive.",
      modifiers: [
        { "stat" => "bluff", "type" => "racial", "value" => 2 },
        { "stat" => "intimidate", "type" => "racial", "value" => 2 },
        { "stat" => "sense_motive", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Minor Change Shape (Su): Disguise Self at will (+10 Disguise)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "+2 Racial Bonus on Saves vs Sleep and Charm Effects" }
      ]
    },
    {
      name: "Shifter",
      key: "shifter",
      creature_type: "Humanoid (Shapechanger)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Ranger",
      level_adjustment: 0,
      languages: [ "Common" ],
      bonus_languages: "Elven, Gnome, Halfling, Sylvan",
      description: "Lycanthrope-descended humanoids (+2 Dex, -2 Int, -2 Cha) with Low-Light Vision, +2 Balance/Climb/Jump, and Shifting (temporary bestial traits).",
      modifiers: [
        { "stat" => "dexterity", "type" => "racial", "value" => 2 },
        { "stat" => "intelligence", "type" => "racial", "value" => -2 },
        { "stat" => "charisma", "type" => "racial", "value" => -2 },
        { "stat" => "balance", "type" => "racial", "value" => 2 },
        { "stat" => "climb", "type" => "racial", "value" => 2 },
        { "stat" => "jump", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Low-Light Vision" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Shifting (Su): Gain temporary physical traits (1 + Con mod rounds)" }
      ]
    },
    {
      name: "Kalashtar",
      key: "kalashtar",
      creature_type: "Humanoid (Human)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Psion",
      level_adjustment: 0,
      languages: [ "Common", "Quori" ],
      bonus_languages: "Draconic, Riedran",
      description: "Humans bonded with benevolent quori spirits who gain +1 power point per character level, +2 saves vs mind-affecting effects, +2 Bluff/Diplomacy/Intimidate, and Mindlink (1/day).",
      modifiers: [
        { "stat" => "bluff", "type" => "racial", "value" => 2 },
        { "stat" => "diplomacy", "type" => "racial", "value" => 2 },
        { "stat" => "intimidate", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Naturally Psionic (+1 Power Point per Character Level)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "+2 Racial Bonus on Saves vs Mind-Affecting Spells/Abilities" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Mindlink (1/day, psi-like ability) & Immunity to Dream/Nightmare" }
      ]
    }
  ],

  "Magic of Incarnum" => [
    {
      name: "Azurin",
      key: "azurin",
      creature_type: "Humanoid (Human)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Soulborn",
      level_adjustment: 0,
      languages: [ "Common" ],
      bonus_languages: "Any (other than secret languages, such as Druidic)",
      description: "Incarnum-infused humans who trade the human bonus skill points for +1 bonus essentia at 1st level while keeping the human bonus feat.",
      modifiers: [
        { "stat" => "specAbil", "type" => "racial", "value" => "Bonus Feat (1st Level)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Essentia Pool (+1 Bonus Essentia)" }
      ]
    }
  ],

    "Stormwrack" => [
    {
      name: "Aventi",
      key: "aventi",
      creature_type: "Humanoid (Aquatic, Human)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Any",
      level_adjustment: 0,
      languages: [ "Common" ],
      bonus_languages: "Aquan, Elven, Sahuagin",
      description: "Amphibious descendants of a sunken human empire with a 30 ft. swim speed and +1 caster level on water spells.",
      modifiers: [
        { "stat" => "specAbil", "type" => "racial", "value" => "Amphibious & Swim Speed 30 ft." },
        { "stat" => "specAbil", "type" => "racial", "value" => "+1 Caster Level on Water Descriptor Spells" }
      ]
    },
    {
      name: "Darfellan",
      key: "darfellan",
      creature_type: "Humanoid (Aquatic)",
      size: "Medium",
      base_speed: 20,
      favored_class: "Barbarian",
      level_adjustment: 0,
      languages: [ "Darfellan" ],
      bonus_languages: "Aquan, Common, Sahuagin",
      description: "Orca-like coastal hunters (+2 Str, -2 Dex) with a 40 ft. swim speed, echolocation, bite attack, and bonuses against sahuagin.",
      modifiers: [
        { "stat" => "strength", "type" => "racial", "value" => 2 },
        { "stat" => "dexterity", "type" => "racial", "value" => -2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Swim Speed 40 ft. & Hold Breath (8x Con rounds)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Echolocation (Blindsense 20 ft. underwater) & Bite (1d6)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "+2 Attack and Damage vs Sahuagin" }
      ]
    },
    {
      name: "Hadozee",
      key: "hadozee",
      creature_type: "Humanoid (Hadozee)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Rogue",
      level_adjustment: 0,
      languages: [ "Common", "Hadozee" ],
      bonus_languages: "Aquan, Elven, Halfling",
      description: "Simian deckhands (+2 Dex, -2 Cha) with skin flaps for gliding and +4 racial bonuses to Balance and Climb.",
      modifiers: [
        { "stat" => "dexterity", "type" => "racial", "value" => 2 },
        { "stat" => "charisma", "type" => "racial", "value" => -2 },
        { "stat" => "balance", "type" => "racial", "value" => 4 },
        { "stat" => "climb", "type" => "racial", "value" => 4 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Gliding (20 ft. forward per 5 ft. descent)" }
      ]
    }
  ],

    "Frostburn" => [
    {
      name: "Neanderthal",
      key: "neanderthal",
      creature_type: "Humanoid (Human)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Barbarian",
      level_adjustment: 0,
      languages: [ "Common" ],
      bonus_languages: "Dwarven, Giant, Orc",
      description: "Hardy ice-age hunters (+2 Str, +2 Con, -2 Dex, -2 Int) with extreme weather tolerance, keen senses, and primitive weapon mastery.",
      modifiers: [
        { "stat" => "strength", "type" => "racial", "value" => 2 },
        { "stat" => "constitution", "type" => "racial", "value" => 2 },
        { "stat" => "dexterity", "type" => "racial", "value" => -2 },
        { "stat" => "intelligence", "type" => "racial", "value" => -2 },
        { "stat" => "listen", "type" => "racial", "value" => 2 },
        { "stat" => "spot", "type" => "racial", "value" => 2 },
        { "stat" => "survival", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Climate Tolerant (-20° to 140° F) & +1 Attack with Primitive Weapons" }
      ]
    },
    {
      name: "Uldra",
      key: "uldra",
      creature_type: "Fey",
      size: "Small",
      base_speed: 20,
      favored_class: "Druid",
      level_adjustment: 1,
      languages: [ "Common", "Sylvan" ],
      bonus_languages: "Dwarven, Giant, Gnome, Goblin",
      description: "Small frost-touched fey (+2 Con, +2 Wis, -2 Str) with Cold Resistance 5, Darkvision 120 ft., and a chilling weapon touch.",
      modifiers: [
        { "stat" => "constitution", "type" => "racial", "value" => 2 },
        { "stat" => "wisdom", "type" => "racial", "value" => 2 },
        { "stat" => "strength", "type" => "racial", "value" => -2 },
        { "stat" => "knowledge_nature", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Darkvision 120 ft. & Cold Resistance 5" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Frosty Touch (+1 cold damage on melee/unarmed hits)" }
      ]
    }
  ],

    "Sandstorm" => [
    {
      name: "Asherati",
      key: "asherati",
      creature_type: "Humanoid (Asherati)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Rogue",
      level_adjustment: 0,
      languages: [ "Asherati", "Common" ],
      bonus_languages: "Bhuka, Giant, Goblin",
      description: "Dune-swimming nomads with +1 natural armor, Heat Endurance, glowing skin, and stealth bonuses in sand.",
      modifiers: [
        { "stat" => "natural_armor", "type" => "racial", "value" => 1 },
        { "stat" => "hide", "type" => "racial", "value" => 2 },
        { "stat" => "move_silently", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Sandswim, Heat Endurance, & Body Lamp (illumination/dazzle 1/day)" }
      ]
    },
    {
      name: "Bhuka",
      key: "bhuka",
      creature_type: "Humanoid (Goblinoid)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Druid",
      level_adjustment: 0,
      languages: [ "Bhuka", "Common" ],
      bonus_languages: "Draconic, Gnoll, Goblin",
      description: "Desert-adapted goblinoids (+2 Dex, -2 Str) that ignore shallow sand penalties, sense underground water, and resist heat.",
      modifiers: [
        { "stat" => "dexterity", "type" => "racial", "value" => 2 },
        { "stat" => "strength", "type" => "racial", "value" => -2 },
        { "stat" => "knowledge_nature", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Heat Endurance, Water Sense (100 ft.), & Sure Feet in Sand" }
      ]
    }
  ],

    "Forgotten Realms" => [
    {
      name: "Strongheart Halfling",
      key: "strongheart_halfling",
      creature_type: "Humanoid (Halfling)",
      size: "Small",
      base_speed: 20,
      favored_class: "Rogue",
      level_adjustment: 0,
      languages: [ "Common", "Halfling" ],
      bonus_languages: "Dwarven, Gnoll, Goblin, Halruaan, Shaaran",
      description: "Industrious southern halflings (+2 Dex, -2 Str) who trade the standard +1 save bonus for a bonus feat at 1st level.",
      modifiers: [
        { "stat" => "dexterity", "type" => "racial", "value" => 2 },
        { "stat" => "strength", "type" => "racial", "value" => -2 },
        { "stat" => "climb", "type" => "racial", "value" => 2 },
        { "stat" => "jump", "type" => "racial", "value" => 2 },
        { "stat" => "listen", "type" => "racial", "value" => 2 },
        { "stat" => "move_silently", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Bonus Feat (1st Level) & +2 Morale Saves vs Fear" }
      ]
    },
    {
      name: "Gold Dwarf",
      key: "gold_dwarf",
      creature_type: "Humanoid (Dwarf)",
      size: "Medium",
      base_speed: 20,
      favored_class: "Fighter",
      level_adjustment: 0,
      languages: [ "Common", "Dwarven" ],
      bonus_languages: "Giant, Gnome, Goblin, Terran, Untheric",
      description: "Proud Great Rift dwarves (+2 Con, -2 Dex) who gain +1 attack against aberrations instead of orcs and goblinoids.",
      modifiers: [
        { "stat" => "constitution", "type" => "racial", "value" => 2 },
        { "stat" => "dexterity", "type" => "racial", "value" => -2 },
        { "stat" => "ignore_encumbrance_speed", "type" => "racial", "value" => 1 },
        { "stat" => "appraise", "type" => "racial", "value" => 2 },
        { "stat" => "craft", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Darkvision 60 ft., Stonecunning, & +1 Attack vs Aberrations" }
      ]
    },
        {
      name: "Air Genasi",
      key: "air_genasi",
      creature_type: "Outsider (Native)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Fighter",
      level_adjustment: 1,
      languages: [ "Common" ],
      bonus_languages: "Any (other than secret languages, such as Druidic)",
      description: "Breezy, quick-witted elemental planetouched (+2 Dex, +2 Int, -2 Wis, -2 Cha) with Darkvision 60 ft., Breathless trait, and Levitate (1/day).",
      modifiers: [
        { "stat" => "dexterity", "type" => "racial", "value" => 2 },
        { "stat" => "intelligence", "type" => "racial", "value" => 2 },
        { "stat" => "wisdom", "type" => "racial", "value" => -2 },
        { "stat" => "charisma", "type" => "racial", "value" => -2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Darkvision 60 ft. & Breathless (immune to drowning/suffocation)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "+1 Saves vs Air Spells/Effects (+1 per 5 class levels)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Levitate (1/day, spell-like ability)" }
      ]
    },
    {
      name: "Earth Genasi",
      key: "earth_genasi",
      creature_type: "Outsider (Native)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Fighter",
      level_adjustment: 1,
      languages: [ "Common" ],
      bonus_languages: "Any (other than secret languages, such as Druidic)",
      description: "Stoic, powerfully built elemental planetouched (+2 Str, +2 Con, -2 Wis, -2 Cha) with Darkvision 60 ft. and Pass Without Trace (1/day).",
      modifiers: [
        { "stat" => "strength", "type" => "racial", "value" => 2 },
        { "stat" => "constitution", "type" => "racial", "value" => 2 },
        { "stat" => "wisdom", "type" => "racial", "value" => -2 },
        { "stat" => "charisma", "type" => "racial", "value" => -2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Darkvision 60 ft." },
        { "stat" => "specAbil", "type" => "racial", "value" => "+1 Saves vs Earth Spells/Effects (+1 per 5 class levels)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Pass Without Trace (1/day, spell-like ability)" }
      ]
    },
    {
      name: "Fire Genasi",
      key: "fire_genasi",
      creature_type: "Outsider (Native)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Fighter",
      level_adjustment: 1,
      languages: [ "Common" ],
      bonus_languages: "Any (other than secret languages, such as Druidic)",
      description: "Hot-tempered, sharp-minded elemental planetouched (+2 Int, -2 Cha) with Darkvision 60 ft. and Control Flame (1/day).",
      modifiers: [
        { "stat" => "intelligence", "type" => "racial", "value" => 2 },
        { "stat" => "charisma", "type" => "racial", "value" => -2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Darkvision 60 ft." },
        { "stat" => "specAbil", "type" => "racial", "value" => "+1 Saves vs Fire Spells/Effects (+1 per 5 class levels)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Control Flame (1/day, spell-like ability)" }
      ]
    },
    {
      name: "Water Genasi",
      key: "water_genasi",
      creature_type: "Outsider (Native)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Fighter",
      level_adjustment: 1,
      languages: [ "Common" ],
      bonus_languages: "Any (other than secret languages, such as Druidic)",
      description: "Patient, adaptable elemental planetouched (+2 Con, -2 Cha) with Darkvision 60 ft., a 30 ft. swim speed, water breathing, and Create Water (1/day).",
      modifiers: [
        { "stat" => "constitution", "type" => "racial", "value" => 2 },
        { "stat" => "charisma", "type" => "racial", "value" => -2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Darkvision 60 ft., Swim Speed 30 ft., & Breathe Water" },
        { "stat" => "specAbil", "type" => "racial", "value" => "+1 Saves vs Water Spells/Effects (+1 per 5 class levels)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Create Water (1/day, spell-like ability)" }
      ]
    },
        {
      name: "Sun Elf",
      key: "sun_elf",
      creature_type: "Humanoid (Elf)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Wizard",
      level_adjustment: 0,
      languages: [ "Common", "Elven" ],
      bonus_languages: "Auran, Celestial, Chondathan, Gnome, Halfling, Illuskan, Sylvan",
      description: "Scholarly gold-skinned high elves (+2 Int, -2 Con) with Low-Light Vision, sleep immunity, and keen senses.",
      modifiers: [
        { "stat" => "intelligence", "type" => "racial", "value" => 2 },
        { "stat" => "constitution", "type" => "racial", "value" => -2 },
        { "stat" => "listen", "type" => "racial", "value" => 2 },
        { "stat" => "search", "type" => "racial", "value" => 2 },
        { "stat" => "spot", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Low-Light Vision & Automatic Secret Door Search (5 ft.)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Immunity to Sleep, +2 Saves vs Enchantment" }
      ]
    },
    {
      name: "Moon Elf",
      key: "moon_elf",
      creature_type: "Humanoid (Elf)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Wizard",
      level_adjustment: 0,
      languages: [ "Common", "Elven" ],
      bonus_languages: "Auran, Chondathan, Gnome, Halfling, Illuskan, Sylvan",
      description: "Silver-skinned elves (+2 Dex, -2 Con) who are the most common and open-minded of Faerûn's elven subraces.",
      modifiers: [
        { "stat" => "dexterity", "type" => "racial", "value" => 2 },
        { "stat" => "constitution", "type" => "racial", "value" => -2 },
        { "stat" => "listen", "type" => "racial", "value" => 2 },
        { "stat" => "search", "type" => "racial", "value" => 2 },
        { "stat" => "spot", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Low-Light Vision & Automatic Secret Door Search (5 ft.)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Immunity to Sleep, +2 Saves vs Enchantment" }
      ]
    },
    {
      name: "Wood Elf",
      key: "wood_elf",
      creature_type: "Humanoid (Elf)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Ranger",
      level_adjustment: 0,
      languages: [ "Common", "Elven" ],
      bonus_languages: "Chondathan, Draconic, Gnoll, Gnome, Goblin, Sylvan",
      description: "Copper-skinned forest dwellers (+2 Str, +2 Dex, -2 Con, -2 Int) who favor martial stealth and archery over arcane study.",
      modifiers: [
        { "stat" => "strength", "type" => "racial", "value" => 2 },
        { "stat" => "dexterity", "type" => "racial", "value" => 2 },
        { "stat" => "constitution", "type" => "racial", "value" => -2 },
        { "stat" => "intelligence", "type" => "racial", "value" => -2 },
        { "stat" => "listen", "type" => "racial", "value" => 2 },
        { "stat" => "search", "type" => "racial", "value" => 2 },
        { "stat" => "spot", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Low-Light Vision & Automatic Secret Door Search (5 ft.)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Immunity to Sleep, +2 Saves vs Enchantment" }
      ]
    },
    {
      name: "Wild Elf",
      key: "wild_elf",
      creature_type: "Humanoid (Elf)",
      size: "Medium",
      base_speed: 30,
      favored_class: "Sorcerer",
      level_adjustment: 0,
      languages: [ "Common", "Elven" ],
      bonus_languages: "Gnoll, Illuskan, Orc, Sylvan, Tashalan",
      description: "Reclusive, tribal woodland elves (+2 Dex, -2 Int) with innate sorcerous talent and traditional elven senses.",
      modifiers: [
        { "stat" => "dexterity", "type" => "racial", "value" => 2 },
        { "stat" => "intelligence", "type" => "racial", "value" => -2 },
        { "stat" => "listen", "type" => "racial", "value" => 2 },
        { "stat" => "search", "type" => "racial", "value" => 2 },
        { "stat" => "spot", "type" => "racial", "value" => 2 },
        { "stat" => "specAbil", "type" => "racial", "value" => "Low-Light Vision & Automatic Secret Door Search (5 ft.)" },
        { "stat" => "specAbil", "type" => "racial", "value" => "Immunity to Sleep, +2 Saves vs Enchantment" }
      ]
    }
  ]
}

races_by_source.each do |source_book, races|
  puts "Seeding #{source_book}..."
  races.each do |attrs|
    race = Race.find_or_initialize_by(key: attrs[:key])
    # Uncomment the line below if your Race model has a source_book column:
    attrs = attrs.merge(source_book: source_book)
    race.update!(attrs)
  end
end

puts "Races seeded: #{Race.count}"
