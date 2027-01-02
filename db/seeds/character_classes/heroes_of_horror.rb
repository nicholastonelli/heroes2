# db/seeds/character_classes/heroes_of_horror.rb
heroes_of_horror_classes = [
  {
    name: "Archivist",
    key: "archivist",
    category: "Base",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft decipher_script gather_information heal
      knowledge_arcana knowledge_architecture knowledge_dungeoneering
      knowledge_geography knowledge_history knowledge_local knowledge_nature
      knowledge_nobility knowledge_religion knowledge_planes profession
      search spellcraft
    ],
    prerequisites: nil,
    description: "Scholarly divine spellcaster who transcribes any divine scroll (cleric, druid, paladin, ranger, or domain) into a Prayerbook (Int-based), unlocks Dark Knowledge tactics to buff allies against monsters, and gains Lore Mastery and bonus feats.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Dark Knowledge (Tactics, 3/day) & Scribe Scroll (Bonus Feat)", "name" => "Dark Knowledge (Tactics) & Scribe Scroll" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Lore Mastery (+2 Decipher Script & chosen Knowledge skill)", "name" => "Lore Mastery (2nd)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Dark Knowledge (Puissance, 4/day)", "name" => "Dark Knowledge (Puissance)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Still Mind (+2 saves vs enchantment)", "name" => "Still Mind" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Dark Knowledge (Foe, 5/day)", "name" => "Dark Knowledge (Foe)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Lore Mastery (7th) & Dark Knowledge (6/day)", "name" => "Lore Mastery (7th)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Dark Knowledge (Dread Secret — daze/stun target)", "name" => "Dark Knowledge (Dread Secret)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Bonus Feat (Metamagic / Item Creation / Draconic / Dark Knowledge)", "name" => "Bonus Feat (10th)" },
      { "level" => 11, "stat" => "specAbil", "value" => "Dark Knowledge (Foreknowledge, +1/+2/+3 insight AC vs monsters)", "name" => "Dark Knowledge (Foreknowledge)" },
      { "level" => 13, "stat" => "specAbil", "value" => "Lore Mastery (13th)", "name" => "Lore Mastery (13th)" },
      { "level" => 17, "stat" => "specAbil", "value" => "Lore Mastery (17th)", "name" => "Lore Mastery (17th)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Bonus Feat & Dark Knowledge (11/day)", "name" => "Bonus Feat (20th)" }
    ]
  },
  {
    name: "Dread Necromancer",
    key: "dread_necromancer",
    category: "Base",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft decipher_script disguise hide
      knowledge_arcana knowledge_religion profession spellcraft
    ],
    prerequisites: "Any non-good alignment",
    description: "Spontaneous Charisma-based arcane necromancer who channels Charnel Touch (1d8 + 1/4 levels negative energy), rebukes undead, commands massive undead hordes via Undead Mastery, gains DR/bludgeoning and magic, and transforms into a Lich at 20th level.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Charnel Touch (at will negative energy) & Rebuke Undead", "name" => "Charnel Touch & Rebuke Undead" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Lich Body (DR 2/bludgeoning and magic)", "name" => "Lich Body (DR 2)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Negative Energy Burst (1/day, 1d4/level AoE)", "name" => "Negative Energy Burst (1/day)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Advanced Learning (1st Necromancy) & Mental Bastion (+2 saves vs sleep/stunning/paralysis/poison/disease)", "name" => "Advanced Learning (1st) & Mental Bastion" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Fear Aura (5-ft. radius)", "name" => "Fear Aura" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Scabrous Touch (1/day, Contagion via Charnel Touch)", "name" => "Scabrous Touch (1/day)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Summon Familiar (Imp, Quasit, Vargouille, or Ghostly Visage) & Lich Body (DR 4)", "name" => "Summon Familiar & Lich Body (DR 4)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Advanced Learning (2nd Necromancy) & Undead Mastery (+4 + Cha HD animated/commanded)", "name" => "Advanced Learning (2nd) & Undead Mastery" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Negative Energy Resistance (+4 saves vs negative energy/death)", "name" => "Negative Energy Resistance" },
      { "level" => 10, "stat" => "specAbil", "value" => "Light Fortification (25%)", "name" => "Light Fortification (25%)" },
      { "level" => 11, "stat" => "specAbil", "value" => "Lich Body (DR 6/bludgeoning and magic)", "name" => "Lich Body (DR 6)" },
      { "level" => 12, "stat" => "specAbil", "value" => "Advanced Learning (3rd) & Enervating Touch (1/day, bestow negative level)", "name" => "Advanced Learning (3rd) & Enervating Touch" },
      { "level" => 14, "stat" => "specAbil", "value" => "Mental Bastion (+4 saves)", "name" => "Mental Bastion (+4)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Lich Body (DR 8/bludgeoning and magic)", "name" => "Lich Body (DR 8)" },
      { "level" => 16, "stat" => "specAbil", "value" => "Advanced Learning (4th Necromancy)", "name" => "Advanced Learning (4th)" },
      { "level" => 17, "stat" => "specAbil", "value" => "Medium Fortification (50%)", "name" => "Medium Fortification (50%)" },
      { "level" => 19, "stat" => "specAbil", "value" => "Craft Wondrous Item (Bonus Feat)", "name" => "Craft Wondrous Item" },
      { "level" => 20, "stat" => "specAbil", "value" => "Lich Transformation (Undead type, +2 Cha, +5 natural armor, paralyzing touch, DR 15/bludgeoning and magic)", "name" => "Lich Transformation" }
    ]
  },
  {
    name: "Corrupt Avenger",
    key: "corrupt_avenger",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy gather_information intimidate
      knowledge_arcana knowledge_local knowledge_religion ride sense_motive
    ],
    prerequisites: "Any nongood alignment, BAB +6, Concentration 4 ranks, Intimidate 4 ranks, Knowledge (religion) 2 ranks, Iron Will, Power Attack, must have sworn a vow of vengeance after losing everything",
    description: "Fallen, tainted avenger with full BAB and independent 1st- to 4th-level hexblade/blackguard-style spells who marks a Sworn Foe, enters Tainted Fury, and channels grim resolve.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Grim Resolve (+Cha to Will saves) & Sworn Foe (+1/+2/+3/+4 attack, damage, Bluff, Sense Motive)", "name" => "Grim Resolve & Sworn Foe +1" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Detect Sworn Foe (at will) & Tainted Fury (1/day, +4 Str, +4 Con, -2 AC)", "name" => "Detect Sworn Foe & Tainted Fury (1/day)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Frightful Presence (vs Sworn Foe and allies)", "name" => "Frightful Presence" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Sworn Foe +2", "name" => "Sworn Foe +2" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Tainted Fury (2/day) & Unstoppable (Diehard / continue fighting below 0 HP)", "name" => "Tainted Fury (2/day) & Unstoppable" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Sworn Foe +3", "name" => "Sworn Foe +3" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Tainted Fury (3/day)", "name" => "Tainted Fury (3/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Sworn Foe +4 & Vengeance (1/day, double damage strike vs Sworn Foe)", "name" => "Sworn Foe +4 & Vengeance" }
    ]
  },
  {
    name: "Death Delver",
    key: "death_delver",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal intimidate knowledge_arcana
      knowledge_religion knowledge_planes profession sense_motive spellcraft
    ],
    prerequisites: "Concentration 4 ranks, Heal 8 ranks, Knowledge (religion) 8 ranks, must have survived a near-death experience (reduced to -1 HP or lower, or died and been raised)",
    description: "Threshold-walker between life and death with independent 1st- to 4th-level necromantic/healing divine spellcasting, Rebuke Undead, Death Sense, Diehard, Cheat Death, and immunity to energy drain.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Death Sense (Deathwatch at will), Rebuke Undead, & Spontaneous Casting (Cure/Inflict)", "name" => "Death Sense & Rebuke Undead" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Deadened Soul (+4 saves vs death, energy drain, negative energy)", "name" => "Deadened Soul" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Death Ward (1/day)", "name" => "Death Ward (1/day)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Diehard (Bonus Feat) & Mantled Life (ignore first 10 points of negative energy/level drain)", "name" => "Diehard & Mantled Life" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Fear Aura (1/day, 15-ft. radius)", "name" => "Fear Aura" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Cheat Death (1/day, survive lethal hit at -9 HP and stabilize)", "name" => "Cheat Death" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Death Ward (2/day)", "name" => "Death Ward (2/day)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Positive/Negative Energy Resistance 10", "name" => "Energy Resistance 10" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Nine Lives (immunity to death effects and negative levels)", "name" => "Nine Lives" },
      { "level" => 10, "stat" => "specAbil", "value" => "Undying Soul (rise automatically via True Resurrection 1/week upon death)", "name" => "Undying Soul" }
    ]
  },
  {
    name: "Fiend-Blooded",
    key: "fiend_blooded",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft disguise intimidate knowledge_arcana
      knowledge_planes profession sense_motive spellcraft
    ],
    prerequisites: "Any nongood alignment, Knowledge (arcana) 8 ranks, Knowledge (the planes) 8 ranks, Bloodline of Fire (or similar heritage feat), Eschew Materials, spontaneous arcane casting (Cha-based)",
    description: "Abyssal- or infernal-blooded sorcerer/bard (9/10 arcane spellcasting) who awakens fiendish ability boosts, energy resistances, expanded fire/evil/illusion/enchantment spells, and transforms into a half-fiend.",
    features: [
      { "level" => 1,  "stat" => "charisma", "type" => "inherent", "value" => 1, "name" => "Fiendish Sorcery (1st) & Bloodline Ability (+1 Cha)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Smite Good (1/day) & Resistance to Fire 5", "name" => "Smite Good & Fire Resistance 5" },
      { "level" => 3,  "stat" => "dexterity", "type" => "inherent", "value" => 1, "name" => "Fiendish Sorcery (2nd) & Bloodline Ability (+1 Dex)" },
      { "level" => 4,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Fiendish Exaltation (+1 Natural Armor, Claws & Bite)" },
      { "level" => 5,  "stat" => "intelligence", "type" => "inherent", "value" => 1, "name" => "Fiendish Sorcery (3rd) & Bloodline Ability (+1 Int)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Resistance to Acid/Cold/Electricity 5 & Fire 10", "name" => "Fiendish Resistances" },
      { "level" => 7,  "stat" => "constitution", "type" => "inherent", "value" => 1, "name" => "Fiendish Sorcery (4th) & Bloodline Ability (+1 Con)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Fiendish Sight (Darkvision 60 ft. & See in Darkness)", "name" => "Fiendish Sight" },
      { "level" => 9,  "stat" => "strength", "type" => "inherent", "value" => 1, "name" => "Fiendish Sorcery (5th) & Bloodline Ability (+1 Str)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Fiendish Heritage (Half-Fiend template, wings, DR 5/magic, SR 10 + HD)", "name" => "Fiendish Heritage (Half-Fiend)" }
    ]
  },
  {
    name: "Purifier of the Hallowed Doctrine",
    key: "purifier_of_the_hallowed_doctrine",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal intimidate knowledge_arcana
      knowledge_planes knowledge_religion profession sense_motive spellcraft
    ],
    prerequisites: "Any lawful or good alignment, Knowledge (religion) 8 ranks, Spellcraft 4 ranks, Pure Soul, ability to cast 2nd-level divine spells",
    description: "Inquisitor of spiritual taint (8/10 divine spellcasting) who detects depravity and corruption at will, purges taint from allies and artifacts, and turns/destroys tainted creatures.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Detect Taint (at will), Purify Self, & Turn Undead Stack", "name" => "Detect Taint & Purify Self" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Cleanse Taint (1/day, remove depravity/corruption from target)", "name" => "Cleanse Taint (1/day)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Taint Ward (+4 sacred saves vs taint-inducing effects)", "name" => "Taint Ward" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Smite Tainted (1/day, +Cha attack, +class level damage)", "name" => "Smite Tainted (1/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Cleanse Taint (2/day) & Consecrate Aura", "name" => "Cleanse Taint (2/day) & Consecrate Aura" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Purify Location (Hallow / cleanse tainted ground 1/week)", "name" => "Purify Location" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Smite Tainted (2/day) & Cleanse Taint (3/day)", "name" => "Smite Tainted (2/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Beacon of Purity (total immunity to taint & 20-ft. purification aura)", "name" => "Beacon of Purity" }
    ]
  },
  {
    name: "Tainted Scholar",
    key: "tainted_scholar",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft decipher_script gather_information intimidate
      knowledge_arcana knowledge_history knowledge_planes knowledge_religion
      profession search spellcraft
    ],
    prerequisites: "Any non-good alignment, Concentration 8 ranks, Knowledge (arcana) 8 ranks, Knowledge (religion) 4 ranks, Spellcraft 8 ranks, ability to cast 1st-level arcane spells, moderate Taint score",
    description: "Forbidden-lore arcanist (10/10 spellcasting) who substitutes their Taint (Depravity/Corruption) score in place of Intelligence or Charisma for bonus spells and save DCs, fuels casting with blood, and unlocks Dark Secrets.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Tainted Spellcasting (use Depravity/Corruption for bonus spells & DCs) & Lore", "name" => "Tainted Spellcasting & Lore" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Bloodseeking Spell (1/day, +2 CL/DC via self-inflicted Con damage)", "name" => "Bloodseeking Spell" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Secret (1st Forbidden Lore)", "name" => "Secret (1st)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Tainted Rapture (temporarily boost taint for +2 CL)", "name" => "Tainted Rapture" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Secret (2nd Forbidden Lore)", "name" => "Secret (2nd)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Stain the Soul (inflict taint on target with spell)", "name" => "Stain the Soul" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Secret (3rd Forbidden Lore)", "name" => "Secret (3rd)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Heretic's Luck (reroll failed Will save 1/day)", "name" => "Heretic's Luck" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Secret (4th Forbidden Lore)", "name" => "Secret (4th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Tainted Apotheosis (immune to negative taint threshold death)", "name" => "Tainted Apotheosis" }
    ]
  }
]

CharacterClassSeeder.seed_book("Heroes of Horror", heroes_of_horror_classes)
