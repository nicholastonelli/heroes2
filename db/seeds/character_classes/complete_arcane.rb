# db/seeds/character_classes/complete_arcane.rb
complete_arcane_classes = [
  {
    name: "Warlock",
    key: "warlock",
    category: "Base",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft disguise intimidate jump knowledge_arcana
      knowledge_religion knowledge_planes profession sense_motive spellcraft use_magic_device
    ],
    prerequisites: nil,
    description: "Chaotic or evil arcane channeler who fires at-will Eldritch Blasts (+1d6 to +9d6), uses Least/Lesser/Greater/Dark Invocations at will, gains DR/cold iron and Fiendish Resilience, and crafts magic items without knowing spells.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Eldritch Blast +1d6 & Invocation (Least)", "name" => "Eldritch Blast +1d6 & Least Invocation" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Detect Magic (At Will)", "name" => "Detect Magic" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Eldritch Blast +2d6 & Damage Reduction 1/cold iron", "name" => "Eldritch Blast +2d6 & DR 1/cold iron" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Deceive Item (Take 10 on Use Magic Device)", "name" => "Deceive Item" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Eldritch Blast +3d6", "name" => "Eldritch Blast +3d6" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Invocation (Lesser)", "name" => "Lesser Invocation" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Eldritch Blast +4d6 & Damage Reduction 2/cold iron", "name" => "Eldritch Blast +4d6 & DR 2/cold iron" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Fiendish Resilience 1 (Fast Healing 1 for 2 min)", "name" => "Fiendish Resilience 1" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Eldritch Blast +5d6", "name" => "Eldritch Blast +5d6" },
      { "level" => 10, "stat" => "specAbil", "value" => "Energy Resistance 5 (Two Elements)", "name" => "Energy Resistance 5" },
      { "level" => 11, "stat" => "specAbil", "value" => "Eldritch Blast +6d6, DR 3/cold iron, & Invocation (Greater)", "name" => "Eldritch Blast +6d6 & Greater Invocation" },
      { "level" => 12, "stat" => "specAbil", "value" => "Imbue Item (Craft magic items via UMD check)", "name" => "Imbue Item" },
      { "level" => 13, "stat" => "specAbil", "value" => "Eldritch Blast +7d6 & Fiendish Resilience 2", "name" => "Eldritch Blast +7d6 & Fiendish Resilience 2" },
      { "level" => 15, "stat" => "specAbil", "value" => "Eldritch Blast +8d6 & Damage Reduction 4/cold iron", "name" => "Eldritch Blast +8d6 & DR 4/cold iron" },
      { "level" => 16, "stat" => "specAbil", "value" => "Invocation (Dark)", "name" => "Dark Invocation" },
      { "level" => 17, "stat" => "specAbil", "value" => "Eldritch Blast +9d6", "name" => "Eldritch Blast +9d6" },
      { "level" => 18, "stat" => "specAbil", "value" => "Fiendish Resilience 5", "name" => "Fiendish Resilience 5" },
      { "level" => 19, "stat" => "specAbil", "value" => "Damage Reduction 5/cold iron", "name" => "DR 5/cold iron" },
      { "level" => 20, "stat" => "specAbil", "value" => "Energy Resistance 10 (Two Elements)", "name" => "Energy Resistance 10" }
    ]
  },
  {
    name: "Warmage",
    key: "warmage",
    category: "Base",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft intimidate knowledge_arcana knowledge_history profession spellcraft
    ],
    prerequisites: nil,
    description: "Armored battlefield evoker who casts spontaneously from the entire Warmage spell list, adds Intelligence to spell damage (Warmage Edge), and casts in light and medium armor without arcane spell failure.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Armored Mage (Light) & Warmage Edge (+Int to spell damage)", "name" => "Armored Mage (Light) & Warmage Edge" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Advanced Learning (1st)", "name" => "Advanced Learning (1st)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Advanced Learning (2nd)", "name" => "Advanced Learning (2nd)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Sudden Empower (Bonus Metamagic Feat)", "name" => "Sudden Empower" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Armored Mage (Medium)", "name" => "Armored Mage (Medium)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Sudden Enlarge (Bonus Metamagic Feat)", "name" => "Sudden Enlarge" },
      { "level" => 11, "stat" => "specAbil", "value" => "Advanced Learning (3rd)", "name" => "Advanced Learning (3rd)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Sudden Widen (Bonus Metamagic Feat)", "name" => "Sudden Widen" },
      { "level" => 16, "stat" => "specAbil", "value" => "Advanced Learning (4th)", "name" => "Advanced Learning (4th)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Sudden Maximize (Bonus Metamagic Feat)", "name" => "Sudden Maximize" }
    ]
  },
  {
    name: "Wu Jen",
    key: "wu_jen",
    category: "Base",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft knowledge_arcana knowledge_architecture knowledge_dungeoneering
      knowledge_geography knowledge_history knowledge_local knowledge_nature
      knowledge_nobility knowledge_religion knowledge_planes profession spellcraft
    ],
    prerequisites: nil,
    description: "Elemental mystic who masters Earth, Fire, Metal, Water, and Wood magic, gains Watchful Spirit initiative rerolls, Spell Secrets (permanent metamagic on chosen spells), and abides by mystical Taboos.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Watchful Spirit (1/day reroll Initiative) & Bonus Metamagic Feat", "name" => "Watchful Spirit & Bonus Metamagic Feat" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Spell Secret (1st) & Taboo", "name" => "Spell Secret (1st) & Taboo" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Elemental Mastery (+2 CL on chosen element)", "name" => "Elemental Mastery" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Spell Secret (2nd) & Taboo", "name" => "Spell Secret (2nd) & Taboo" },
      { "level" => 15, "stat" => "specAbil", "value" => "Spell Secret (3rd) & Taboo", "name" => "Spell Secret (3rd) & Taboo" }
    ]
  },
  {
    name: "Acolyte of the Skin",
    key: "acolyte_of_the_skin",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[concentration craft hide intimidate knowledge_arcana knowledge_planes listen spellcraft spot],
    prerequisites: "Any nongood alignment, Knowledge (planes) 4 ranks, ability to cast 3rd-level arcane spells or use a lesser invocation, must bond a fiendish skin",
    description: "Occultist who grafts a living fiendish skin onto their body (5/10 casting/invocation progression), gaining natural armor, darkvision, poison, energy resistances, and the Outsider type.",
    features: [
      { "level" => 1,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Wear Fiendish Skin (+1 Natural Armor) & Flame Resistant" },
      { "level" => 2,  "stat" => "dexterity", "type" => "inherent", "value" => 2, "name" => "Fiendish Glare & Skin Adaptation (+2 Dex)" },
      { "level" => 3,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Natural Armor +2 & Cold Resistant" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Darkvision 60 ft. & Poison (1/day)", "name" => "Darkvision & Poison (1/day)" },
      { "level" => 5,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Natural Armor +3 & Acid Resistant" },
      { "level" => 6,  "stat" => "constitution", "type" => "inherent", "value" => 2, "name" => "Skin Adaptation (+2 Con) & Glare of the Pit" },
      { "level" => 7,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Natural Armor +4 & Electricity Resistant" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Summon Fiend (1/day)", "name" => "Summon Fiend" },
      { "level" => 9,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Natural Armor +5 & Damage Reduction 10/good" },
      { "level" => 10, "stat" => "specAbil", "value" => "Symbiosis (Outsider type, native)", "name" => "Symbiosis (Outsider Type)" }
    ]
  },
  {
    name: "Alienist",
    key: "alienist",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[concentration craft gather_information knowledge_arcana knowledge_planes listen profession spellcraft spot],
    prerequisites: "Any nonlawful alignment, Knowledge (planes) 8 ranks, Augment Summoning, ability to cast Summon Monster III",
    description: "Far Realm summoner (10/10 spellcasting) who calls pseudonatural creatures from beyond reality, gains alien blessings, and transcends into an immortal alien aberration.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Summon Alien (Pseudonatural template on summons)", "name" => "Summon Alien" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Alien Blessing (+1 insight all saves, -2 Wis)", "name" => "Alien Blessing" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Metamagic Secret (1st)", "name" => "Metamagic Secret (1st)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Mad Certainty (Phobia, +1 insight attack/saves/checks)", "name" => "Mad Certainty" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Extra Summoning (+1 highest-level summon slot)", "name" => "Extra Summoning" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Insane Certainty (+2 insight, -4 Diplomacy/Handle Animal)", "name" => "Insane Certainty" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Metamagic Secret (2nd)", "name" => "Metamagic Secret (2nd)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Timeless Body", "name" => "Timeless Body" },
      { "level" => 10, "stat" => "specAbil", "value" => "Alien Transcendence (Outsider type, DR 10/magic, Acid/Elec Res 10)", "name" => "Alien Transcendence" }
    ]
  },
  {
    name: "Argent Savant",
    key: "argent_savant",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[concentration craft knowledge_arcana knowledge_architecture knowledge_planes profession spellcraft],
    prerequisites: "Knowledge (arcana) 9 ranks, Spellcraft 9 ranks, Forceful Staff (or any metamagic feat), ability to cast 5th-level arcane spells (at least 3 force spells)",
    description: "Master of pure magical force (4/5 spellcasting) who boosts force spell damage, armor bonuses, and durations while shattering enemy force effects.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Force Specialization (+1 damage/die on force spells)", "name" => "Force Specialization" },
      { "level" => 2, "stat" => "specAbil", "value" => "Force Armor (+2 bonus to force armor/shield spells)", "name" => "Force Armor" },
      { "level" => 3, "stat" => "specAbil", "value" => "Extended Force (free Extend Spell on force spells)", "name" => "Extended Force" },
      { "level" => 4, "stat" => "specAbil", "value" => "Unbind Force (dispel/dismiss force effects)", "name" => "Unbind Force" },
      { "level" => 5, "stat" => "specAbil", "value" => "Ablative Force (convert force spell into immediate damage shield)", "name" => "Ablative Force" }
    ]
  },
  {
    name: "Blood Magus",
    key: "blood_magus",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[concentration craft heal knowledge_arcana profession spellcraft],
    prerequisites: "Concentration 4 ranks, Heal 4 ranks, Great Fortitude, Toughness, ability to cast 3rd-level arcane spells, must have died and returned to life",
    description: "Hemomancer (8/10 spellcasting) who scarifies spell runes into their own skin, stores potions inside their bloodstream, awakens a homunculus, and teleports through living creatures' blood.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Blood Component (+1 CL via self-damage) & Stanch", "name" => "Blood Component & Stanch" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Scarification (scribe spells into own skin)", "name" => "Scarification" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Death Knell (1/day)", "name" => "Death Knell (1/day)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Blood Draught (store potions in bloodstream)", "name" => "Blood Draught" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Homunculus Companion", "name" => "Homunculus Companion" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Bloodseeking Spell (ignore concealment)", "name" => "Bloodseeking Spell" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Thicker Than Water (DR 3/bludgeoning)", "name" => "Thicker Than Water" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Awaken Blood (inflict Con damage)", "name" => "Awaken Blood" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Infusion (share stored blood draughts)", "name" => "Infusion" },
      { "level" => 10, "stat" => "specAbil", "value" => "Bloodwalk (teleport between living creatures)", "name" => "Bloodwalk" }
    ]
  },
  {
    name: "Effigy Master",
    key: "effigy_master",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[appraise concentration craft knowledge_arcana profession spellcraft use_magic_device],
    prerequisites: "Craft (any) 10 ranks, Knowledge (arcana) 5 ranks, Spellcraft 5 ranks, Use Magic Device 2 ranks, Craft Wondrous Item, ability to cast Simulacrum",
    description: "Clockwork construct crafter (4/5 spellcasting) who builds lifelike mechanical effigy creatures and repairs constructs with a touch.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Craft Effigy", "name" => "Craft Effigy" },
      { "level" => 2, "stat" => "specAbil", "value" => "Repair Effigy (at will touch healing for constructs)", "name" => "Repair Effigy" },
      { "level" => 3, "stat" => "specAbil", "value" => "Improved Effigy (+2 HD, +2 Str/Dex to crafted effigies)", "name" => "Improved Effigy" },
      { "level" => 4, "stat" => "specAbil", "value" => "Effigy Link (scry/sense through effigy)", "name" => "Effigy Link" },
      { "level" => 5, "stat" => "specAbil", "value" => "Master of Effigies (half cost/time to build effigies)", "name" => "Master of Effigies" }
    ]
  },
  {
    name: "Elemental Savant",
    key: "elemental_savant",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[concentration craft knowledge_arcana knowledge_planes profession spellcraft],
    prerequisites: "Knowledge (arcana) 8 ranks, Knowledge (planes) 4 ranks, Energy Substitution (chosen element), ability to cast 3rd-level arcane spells (at least 3 of chosen element)",
    description: "Elemental archmage (8/10 spellcasting) who converts all energy spells to their chosen element (Air, Earth, Fire, or Water) and transforms into a true Elemental.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Elemental Specialty (convert energy spells) & Resistance 5", "name" => "Elemental Specialty & Resistance 5" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Energy Penetration +1", "name" => "Energy Penetration +1" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Energy Focus +1 (+1 DC elemental spells)", "name" => "Energy Focus +1" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Elemental Resistance 10", "name" => "Elemental Resistance 10" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Energy Penetration +2", "name" => "Energy Penetration +2" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Elemental Resistance 15", "name" => "Elemental Resistance 15" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Energy Focus +2", "name" => "Energy Focus +2" },
      { "level" => 10, "stat" => "specAbil", "value" => "Elemental Perfection (Elemental type, Darkvision 60 ft., elemental immunity)", "name" => "Elemental Perfection" }
    ]
  },
  {
    name: "Enlightened Fist",
    key: "enlightened_fist",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb concentration craft diplomacy escape_artist hide jump
      knowledge_arcana knowledge_religion listen move_silently perform profession
      sense_motive spellcraft spot swim tumble
    ],
    prerequisites: "Concentration 8 ranks, Knowledge (arcana) 5 ranks, Combat Casting, Improved Unarmed Strike, Stunning Fist, ability to cast 1st-level arcane spells",
    description: "Arcane monk (8/10 spellcasting) who channels touch spells through unarmed strikes, stacks levels for monk AC/speed/unarmed damage, and fires spells as rays via Arcane Rejuvenation.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Monk Abilities Stack & Arcane Fist (deliver touch spells via flurry)", "name" => "Monk Stack & Arcane Fist" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Bonus Feat (Combat Casting / Weapon Focus)", "name" => "Bonus Feat" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Fist of Energy (spend Stunning Fist for +1d6 fire/electricity)", "name" => "Fist of Energy" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Ki Strike (Magic)", "name" => "Ki Strike (Magic)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Arcane Rejuvenation (sacrifice spell slot for insight AC/saves)", "name" => "Arcane Rejuvenation" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Hold Ray (store ray spell in unarmed strike)", "name" => "Hold Ray" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Diamond Soul (SR 10 + class levels)", "name" => "Diamond Soul" },
      { "level" => 10, "stat" => "specAbil", "value" => "Diamond Body (poison immunity)", "name" => "Diamond Body" }
    ]
  },
  {
    name: "Fatespinner",
    key: "fatespinner",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[appraise bluff concentration craft diplomacy knowledge_arcana profession sense_motive sleight_of_hand spellcraft],
    prerequisites: "Knowledge (arcana) 10 ranks, Profession (gambler) 5 ranks (or Sleight of Hand 5 ranks), ability to cast 4th-level arcane spells (at least one divination)",
    description: "Probability-bending arcanist (4/5 spellcasting) who accumulates Spin points to boost spell DCs, force save rerolls, and dictate their own destiny.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Spin Fate (spend spin points to boost spell save DCs)", "name" => "Spin Fate" },
      { "level" => 2, "stat" => "specAbil", "value" => "Fickle Finger of Fate (1/day force any d20 reroll)", "name" => "Fickle Finger of Fate" },
      { "level" => 3, "stat" => "specAbil", "value" => "Spin Destiny (apply spin points to own saves/checks)", "name" => "Spin Destiny" },
      { "level" => 4, "stat" => "specAbil", "value" => "Deny Fate (1/day stabilize at -1 HP when killed)", "name" => "Deny Fate" },
      { "level" => 5, "stat" => "specAbil", "value" => "Resist Fate & Seal Fate (impose penalty on target's saves)", "name" => "Resist Fate & Seal Fate" }
    ]
  },
  {
    name: "Geometer",
    key: "geometer",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[appraise concentration craft decipher_script disable_device knowledge_arcana knowledge_architecture profession search spellcraft],
    prerequisites: "Decipher Script 9 ranks, Knowledge (arcana) 9 ranks, Knowledge (architecture and engineering) 4 ranks, Scribe Scroll, ability to cast 3rd-level arcane spells",
    description: "Sacred-geometry wizard (5/5 spellcasting) who inscribes single-page spellglyphs, replaces material components with geometric diagrams, and embeds spells in runes.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Book of Geometry (every spell takes 1 spellbook page) & Glyph of Warding", "name" => "Book of Geometry & Glyph of Warding" },
      { "level" => 2, "stat" => "specAbil", "value" => "Spellglyph (Silent + Still Spell via geometric diagram)", "name" => "Spellglyph" },
      { "level" => 3, "stat" => "specAbil", "value" => "Sigilsight (Read Magic at will & +4 Search/Disable Device vs magical traps)", "name" => "Sigilsight" },
      { "level" => 4, "stat" => "specAbil", "value" => "Pass Sigil (bypass glyphs/symbols without triggering)", "name" => "Pass Sigil" },
      { "level" => 5, "stat" => "specAbil", "value" => "Powerful Spellglyph (+1 spell DC) & Greater Glyph of Warding", "name" => "Powerful Spellglyph & Greater Glyph" }
    ]
  },
  {
    name: "Green Star Adept",
    key: "green_star_adept",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[concentration craft decipher_script intimidate knowledge_arcana knowledge_nature profession spellcraft],
    prerequisites: "BAB +4, Knowledge (arcana) 8 ranks, Knowledge (nature) 4 ranks, Combat Casting, ability to cast 1st-level arcane spells, must ingest a dose of starmetal",
    description: "Transmuter who consumes starmetal elixirs (5/10 arcane spellcasting), trading biological frailty for massive Strength, natural armor, damage reduction, and eventual Construct perfection.",
    features: [
      { "level" => 1,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Starmetal Rigor (+1 Natural Armor) & Damage Reduction 1/adamantine" },
      { "level" => 2,  "stat" => "strength", "type" => "untyped", "value" => 1, "name" => "Improved Fortification (25%) & Otherworldly Str +1" },
      { "level" => 3,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Starmetal Rigor (+2 Natural Armor) & Unnatural Metabolism" },
      { "level" => 4,  "stat" => "strength", "type" => "untyped", "value" => 1, "name" => "Damage Reduction 3/adamantine & Otherworldly Str +2" },
      { "level" => 5,  "stat" => "natural_armor", "type" => "untyped", "value" => 2, "name" => "Starmetal Rigor (+4 Natural Armor) & Null Metabolism" },
      { "level" => 6,  "stat" => "strength", "type" => "untyped", "value" => 1, "name" => "Improved Fortification (50%) & Otherworldly Str +3" },
      { "level" => 7,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Starmetal Rigor (+5 Natural Armor) & Damage Reduction 5/adamantine" },
      { "level" => 8,  "stat" => "strength", "type" => "untyped", "value" => 1, "name" => "Otherworldly Str +4 & Improved Fortification (75%)" },
      { "level" => 9,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Starmetal Rigor (+6 Natural Armor)" },
      { "level" => 10, "stat" => "strength", "type" => "untyped", "value" => 2, "name" => "Emerald Perfection (Construct Type, DR 10/adamantine, +6 Str)" }
    ]
  },
  {
    name: "Initiate of the Sevenfold Veil",
    key: "initiate_of_the_sevenfold_veil",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[concentration craft decipher_script knowledge_arcana knowledge_nature profession spellcraft],
    prerequisites: "Knowledge (arcana) 12 ranks, Knowledge (nature) 4 ranks, Spellcraft 12 ranks, Greater Spell Focus (abjuration), Skill Focus (Spellcraft), Spell Focus (abjuration), ability to cast 4th-level arcane spells (at least 5 abjurations)",
    description: "Supreme abjurer (7/7 spellcasting) who erects immediate chromatic prismatic veils (Red through Violet) around themselves or areas, culminating in Kaleidoscopic Doom.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Warding (1/day, Red & Orange Veils) & Unanswerable Strike (+2 dispel/penetrate SR)", "name" => "Warding (Red & Orange Veils)" },
      { "level" => 2, "stat" => "specAbil", "value" => "Warding (2/day, Yellow Veil) & Reactive Warding (immediate action)", "name" => "Yellow Veil & Reactive Warding" },
      { "level" => 3, "stat" => "specAbil", "value" => "Green Veil", "name" => "Green Veil" },
      { "level" => 4, "stat" => "specAbil", "value" => "Warding (3/day, Blue Veil)", "name" => "Warding (3/day) & Blue Veil" },
      { "level" => 5, "stat" => "specAbil", "value" => "Indigo Veil", "name" => "Indigo Veil" },
      { "level" => 6, "stat" => "specAbil", "value" => "Warding (4/day, Violet Veil)", "name" => "Warding (4/day) & Violet Veil" },
      { "level" => 7, "stat" => "specAbil", "value" => "Double Warding & Kaleidoscopic Doom (1/day)", "name" => "Double Warding & Kaleidoscopic Doom" }
    ]
  },
  {
    name: "Mage of the Arcane Order",
    key: "mage_of_the_arcane_order",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[alchemy concentration craft decipher_script knowledge_arcana profession speak_language spellcraft],
    prerequisites: "Knowledge (arcana) 8 ranks, Spellcraft 8 ranks, Cooperative Spell, any other metamagic feat, ability to prepare and cast 2nd-level arcane spells, guild initiation",
    description: "Guild-bound wizard (10/10 spellcasting) who taps the communal Spellpool to spontaneously call needed wizard spells on the fly and gains bonus metamagic feats and languages.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Guild Member & Spellpool I (1st–3rd level spells)", "name" => "Guild Member & Spellpool I" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Bonus Metamagic Feat (2nd)", "name" => "Bonus Metamagic Feat (2nd)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Bonus Language", "name" => "Bonus Language" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Spellpool II (4th–6th level spells)", "name" => "Spellpool II" },
      { "level" => 5,  "stat" => "specAbil", "value" => "New Spell (free spellbook addition each level)", "name" => "New Spell" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Bonus Metamagic Feat (6th)", "name" => "Bonus Metamagic Feat (6th)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Spellpool III (7th–9th level spells)", "name" => "Spellpool III" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Bonus Language", "name" => "Bonus Language" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Bonus Metamagic Feat (9th)", "name" => "Bonus Metamagic Feat (9th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Regent", "name" => "Regent" }
    ]
  },
  {
    name: "Master Transmogrifist",
    key: "master_transmogrifist",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[bluff concentration craft disguise knowledge_arcana knowledge_nature profession spellcraft],
    prerequisites: "Knowledge (arcana) 8 ranks, Eschew Materials, Spell Focus (transmutation), ability to cast 4th-level arcane spells (including Polymorph)",
    description: "Shapechanging wizard-sorcerer (6/10 spellcasting) who locks in Favored Shapes, shifts forms mid-spell, and blends two monsters into a single Infinite Variety hybrid.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Extended Change & Favored Shape (1st)", "name" => "Extended Change & Favored Shape (1st)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Manifest Spell (cast without verbal/somatic/material in shapechange)", "name" => "Manifest Spell" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Battle Transformation & Favored Shape (2nd)", "name" => "Battle Transformation & Favored Shape (2nd)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Effortless Change (swift action form switch)", "name" => "Effortless Change" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Favored Shape (3rd) & Shapechange Boost (+2 Str/Dex/Con)", "name" => "Favored Shape (3rd) & Shapechange Boost" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Reflexive Change (immediate action defense shift)", "name" => "Reflexive Change" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Favored Shape (4th)", "name" => "Favored Shape (4th)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Spell-Like Ability (use 1 SLA of favored shape)", "name" => "Spell-Like Ability" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Favored Shape (5th)", "name" => "Favored Shape (5th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Infinite Variety (combine traits of two creatures in one form)", "name" => "Infinite Variety" }
    ]
  },
  {
    name: "Mindbender",
    key: "mindbender",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[bluff concentration craft diplomacy intimidate knowledge_arcana profession sense_motive spellcraft],
    prerequisites: "Any nongood alignment, Bluff 4 ranks, Diplomacy 4 ranks, Intimidate 4 ranks, Sense Motive 4 ranks, ability to cast 3rd-level arcane spells (including Charm Person)",
    description: "Telepathic enchanter (5/10 spellcasting) who gains 100-ft. Telepathy at 1st level, binds permanent mind-slaves via Eternal Charm and Dominate, and steals skills from thralls.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Telepathy (100 ft.)", "name" => "Telepathy (100 ft.)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Push the Weak Mind (1/day, Suggestion)", "name" => "Push the Weak Mind (1/day)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Mindread (1/day, Detect Thoughts)", "name" => "Mindread (1/day)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Eternal Charm (1 permanent charmed thrall) & Skill Boost (+2 social)", "name" => "Eternal Charm (1) & Skill Boost" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Push the Weak Mind (2/day)", "name" => "Push the Weak Mind (2/day)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Mindread (2/day) & Enchantment Spell Power (+2 DC/CL)", "name" => "Mindread (2/day) & Enchantment Spell Power" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Eternal Charm (2) & Dominate (1/day)", "name" => "Eternal Charm (2) & Dominate" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Push the Weak Mind (3/day) & Skill Boost (+4 social)", "name" => "Push the Weak Mind (3/day) & Skill Boost +4" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Mindread (3/day)", "name" => "Mindread (3/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Thrall (1 permanent dominated servant)", "name" => "Thrall" }
    ]
  },
  {
    name: "Seeker of the Song",
    key: "seeker_of_the_song",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      appraise balance bluff climb concentration craft decipher_script diplomacy
      disguise escape_artist gather_information hide jump knowledge_arcana
      knowledge_history listen move_silently perform profession sense_motive
      sleight_of_hand spellcraft spot swim tumble use_magic_device
    ],
    prerequisites: "Knowledge (arcana) 13 ranks, Perform (any) 13 ranks, Bardic Music class feature",
    description: "Primordial minstrel who channels elemental Seeker Music (Hymn of Spelldeath, Song of Unmaking, Ballad of Agony) and weaves two bardic songs simultaneously.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Bardic Music Stack & Seeker Music (Rapture of the Song)", "name" => "Seeker Music (Rapture of the Song)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Combine Songs (maintain two songs at once)", "name" => "Combine Songs" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Seeker Music (Burning Melody)", "name" => "Seeker Music (Burning Melody)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Refrain (reactivate song next round without extra use)", "name" => "Refrain" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Seeker Music (Dirge of Frozen Loss)", "name" => "Seeker Music (Dirge of Frozen Loss)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Subvocalize (perform without audible sound)", "name" => "Subvocalize" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Seeker Music (Song of Unmaking)", "name" => "Seeker Music (Song of Unmaking)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Note of Solitude (affect single target only)", "name" => "Note of Solitude" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Seeker Music (Aria of Everywhere)", "name" => "Seeker Music (Aria of Everywhere)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Seeker Music (Hymn of Spelldeath)", "name" => "Seeker Music (Hymn of Spelldeath)" }
    ]
  },
  {
    name: "Sublime Chord",
    key: "sublime_chord",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      appraise balance bluff climb concentration craft decipher_script diplomacy
      disguise escape_artist gather_information hide jump knowledge_arcana
      knowledge_history listen move_silently perform profession sense_motive
      sleight_of_hand spellcraft spot swim tumble use_magic_device
    ],
    prerequisites: "Knowledge (arcana) 13 ranks, Listen 13 ranks, Perform (any) 10 ranks, Profession (astrologer) 6 ranks, Spellcraft 6 ranks, Bardic Music, ability to cast 3rd-level arcane spells",
    description: "Celestial harmonic archmage who unlocks accelerated 4th- through 9th-level sorcerer/wizard spellcasting, stacks caster levels across all arcane classes, and plays Songs of Arcane Power.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Bardic Music Stack, 4th-Level Arcane Casting, & Song of Arcane Power (+1 to +4 CL)", "name" => "4th-Level Casting & Song of Arcane Power" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Bardic Lore & 5th-Level Spells", "name" => "Bardic Lore & 5th-Level Spells" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Song of Cosmic Fire (cone of fire/force damage)", "name" => "Song of Cosmic Fire" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Song of Timelessness (temporal stasis)", "name" => "Song of Timelessness" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Song of Universality (Freedom of Movement + Mind Blank)", "name" => "Song of Universality" },
      { "level" => 9,  "stat" => "specAbil", "value" => "9th-Level Arcane Spells", "name" => "9th-Level Arcane Spells" },
      { "level" => 10, "stat" => "specAbil", "value" => "Song of World-Building (Genesis / Mirage Arcana)", "name" => "Song of World-Building" }
    ]
  },
  {
    name: "Suel Arcanamach",
    key: "suel_arcanamach",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      bluff climb concentration craft jump knowledge_arcana listen move_silently
      profession ride spellcraft spot swim tumble
    ],
    prerequisites: "BAB +6, Concentration 4 ranks, Jump 4 ranks, Spellcraft 5 ranks, Tumble 4 ranks, Combat Casting, Iron Will, proficiency with 4+ martial/exotic weapons",
    description: "Ancient Suloise battle-mage with independent 1st- to 5th-level abjuration/divination/illusion/transmutation spellcasting, reduced armor spell failure, and Extended Spellstrength.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Ignore Spell Failure 5% & Tenacious Spells (+6 dispel DC)", "name" => "Ignore Spell Failure 5% & Tenacious Spells" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Dispelling Strike (1/day, targeted Dispel Magic on melee hit)", "name" => "Dispelling Strike (1/day)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Extended Spellstrength (free Extend Spell on self-targeted spells)", "name" => "Extended Spellstrength" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Ignore Spell Failure 10%", "name" => "Ignore Spell Failure 10%" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Dispelling Strike (2/day)", "name" => "Dispelling Strike (2/day)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Ignore Spell Failure 15%", "name" => "Ignore Spell Failure 15%" },
      { "level" => 10, "stat" => "specAbil", "value" => "Dispelling Strike (3/day) & Ignore Spell Failure 20%", "name" => "Dispelling Strike (3/day) & 20% Ignore" }
    ]
  },
  {
    name: "Wild Mage",
    key: "wild_mage",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[bluff concentration craft knowledge_arcana knowledge_planes profession sleight_of_hand spellcraft use_magic_device],
    prerequisites: "Any chaotic alignment, Knowledge (arcana) 8 ranks, Knowledge (the planes) 4 ranks, Spellcraft 8 ranks, Use Magic Device 4 ranks, Magical Aptitude, any metamagic feat, 1st-level arcane spells",
    description: "Chaos-channeling arcanist (10/10 spellcasting) whose caster level fluctuates wildly (-3 + 1d6), triggers unpredictable Wild Surges, and redirects spells via Reckless Dweomer.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Wild Magic (-3 + 1d6 fluctuating CL)", "name" => "Wild Magic" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Random Deflection (1/day, redirect ranged attack/ray)", "name" => "Random Deflection (1/day)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Student of Chaos (roll twice on Rod of Wonder / chaos tables)", "name" => "Student of Chaos" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Chaotic Mind (permanent Confusion/Lesser Confusion immunity)", "name" => "Chaotic Mind" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Reckless Dweomer (convert any spell slot into Rod of Wonder effect)", "name" => "Reckless Dweomer" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Random Deflection (2/day)", "name" => "Random Deflection (2/day)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Wildstrike (2/day, inflict random magical surge on touch)", "name" => "Wildstrike (2/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Spell Reflection (reflect failed spell back at caster)", "name" => "Spell Reflection" }
    ]
  }
]

CharacterClassSeeder.seed_book("Complete Arcane", complete_arcane_classes)
