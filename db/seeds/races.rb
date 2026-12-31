# db/seeds/races.rb
puts "Seeding D&D 3.5e Core Races..."

core_races = [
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
]

core_races.each do |attrs|
  race = Race.find_or_initialize_by(key: attrs[:key])
  race.update!(attrs)
end

puts "Races seeded: #{Race.count}"
