# db/seeds/character_classes/complete_mage.rb
complete_mage_classes = [
  {
    name: "Abjurant Champion",
    key: "abjurant_champion",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft handle_animal intimidate jump knowledge_arcana ride spellcraft swim
    ],
    prerequisites: "BAB +5, Combat Casting, proficiency with at least one martial weapon, ability to cast 1st-level arcane spells (including at least one abjuration)",
    description: "Premier frontline gish (5/5 arcane spellcasting) with full BAB and d10 Hit Dice who boosts abjuration armor/shield spells, auto-extends and swift-casts abjurations, and burns spell slots for Arcane Boosts.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Abjurant Armor (+class level to abjuration AC) & Extended Abjuration", "name" => "Abjurant Armor & Extended Abjuration" },
      { "level" => 2, "stat" => "specAbil", "value" => "Swift Abjuration (cast abjurations up to half class level as swift actions)", "name" => "Swift Abjuration" },
      { "level" => 4, "stat" => "specAbil", "value" => "Arcane Boost (sacrifice spell slot for swift bonus to attack/damage/AC/saves)", "name" => "Arcane Boost" },
      { "level" => 5, "stat" => "specAbil", "value" => "Martial Arcanist (caster level equals Base Attack Bonus)", "name" => "Martial Arcanist" }
    ]
  },
  {
    name: "Eldritch Disciple",
    key: "eldritch_disciple",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft diplomacy heal intimidate knowledge_arcana
      knowledge_religion knowledge_planes profession sense_motive spellcraft
    ],
    prerequisites: "Alignment matching deity's patron warlock pact, Knowledge (religion) 8 ranks, Eldritch Blast +2d6, Turn or Rebuke Undead, ability to cast 1st-level divine spells",
    description: "Warlock-cleric theurge (9/10 divine spellcasting AND 10/10 warlock invocation/eldritch blast progression) who expends Turn Undead attempts to unleash Gift of the Divine Patron powers.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Dual Progression (Divine Casting + Invocations) & Gift of the Divine Patron (1st)", "name" => "Gift of the Divine Patron (1st)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Gift of the Divine Patron (2nd)", "name" => "Gift of the Divine Patron (2nd)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Gift of the Divine Patron (3rd)", "name" => "Gift of the Divine Patron (3rd)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Damage Reduction +1/cold iron (stacks with Warlock DR)", "name" => "Damage Reduction +1/cold iron" },
      { "level" => 10, "stat" => "specAbil", "value" => "Timeless Body & Gift of the Divine Patron (4th)", "name" => "Timeless Body & Gift (4th)" }
    ]
  },
  {
    name: "Eldritch Theurge",
    key: "eldritch_theurge",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft disguise intimidate knowledge_arcana
      knowledge_planes profession sense_motive spellcraft use_magic_device
    ],
    prerequisites: "Knowledge (arcana) 8 ranks, Knowledge (the planes) 8 ranks, Eldritch Blast +2d6, ability to cast 2nd-level arcane spells",
    description: "Warlock-wizard/sorcerer hybrid (10/10 arcane spellcasting AND 10/10 warlock invocation/eldritch blast progression) who embeds area spells into Eldritch Blasts and fuses touch spells with blast essences.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Dual Progression (Arcane Casting + Invocations) & Eldritch Spellweave", "name" => "Eldritch Spellweave" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Damage Reduction +1/cold iron & Fiendish Resilience +1", "name" => "DR +1 & Fiendish Resilience +1" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Spellblast (deliver area spell inside Eldritch Blast)", "name" => "Spellblast" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Damage Reduction +2/cold iron & Fiendish Resilience +2", "name" => "DR +2 & Fiendish Resilience +2" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Damage Reduction +3/cold iron & Fiendish Resilience +5", "name" => "DR +3 & Fiendish Resilience +5" },
      { "level" => 10, "stat" => "specAbil", "value" => "Greatreach Blast (deliver touch spells via Eldritch Blast up to 250 ft.)", "name" => "Greatreach Blast" }
    ]
  },
  {
    name: "Enlightened Spirit",
    key: "enlightened_spirit",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal intimidate knowledge_arcana
      knowledge_religion knowledge_planes profession sense_motive spellcraft
    ],
    prerequisites: "Any good alignment, Knowledge (the planes) 8 ranks, Knowledge (religion) 4 ranks, Eldritch Blast +3d6",
    description: "Celestial-touched warlock who gains independent celestial invocations, Spirit Blast (+1d6 to +5d6 vs undead/evil outsiders), Aura of Courage, Aura of Menace, and feathered wings.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Aura of Courage, Spirit Blast +1d6, & Celestial Invocation (Endure Exposure)", "name" => "Aura of Courage & Spirit Blast +1d6" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Aura of Menace (-2 enemy attack/AC/saves)", "name" => "Aura of Menace" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Spirit Blast +2d6 & Celestial Invocation (See the Unseen)", "name" => "Spirit Blast +2d6 & See the Unseen" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Energy Resistance 5 (Acid/Cold/Electricity)", "name" => "Energy Resistance 5" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Spirit Blast +3d6 & Celestial Invocation (Flee the Scene)", "name" => "Spirit Blast +3d6 & Flee the Scene" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Shape-Changing Blast (Eldritch Chain / Eldritch Cone)", "name" => "Shape-Changing Blast" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Spirit Blast +4d6 & Celestial Invocation (Chilling Tentacles)", "name" => "Spirit Blast +4d6 & Chilling Tentacles" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Spirit Flight (Fly at land speed, good)", "name" => "Spirit Flight" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Spirit Blast +5d6 & Celestial Invocation (Devour Magic)", "name" => "Spirit Blast +5d6 & Devour Magic" },
      { "level" => 10, "stat" => "specAbil", "value" => "Holy Blast & Tongues (permanent)", "name" => "Holy Blast & Tongues" }
    ]
  },
  {
    name: "Lyric Thaumaturge",
    key: "lyric_thaumaturge",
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
    prerequisites: "Knowledge (arcana) 6 ranks, Perform (any) 9 ranks, Melodic Casting, Bardic Music, ability to cast 2nd-level arcane spells",
    description: "Arcane battle-bard (10/10 bard spellcasting) who expands their spell repertoire with sorcerer/wizard spells, gains bonus spell slots, and empowers spells via Captivating Melody and Sonic Might.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Bardic Music Stack & Bonus Spell Slot (1st)", "name" => "Bardic Music Stack & Bonus Slot" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Spell Secret (1st sorcerer/wizard spell) & Captivating Melody (+2 spell DC)", "name" => "Spell Secret (1st) & Captivating Melody" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Sonic Might (+1d6 sonic damage per spell level)", "name" => "Sonic Might" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Spell Secret (2nd sorcerer/wizard spell)", "name" => "Spell Secret (2nd)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Spell Secret (3rd sorcerer/wizard spell)", "name" => "Spell Secret (3rd)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Spell Secret (4th sorcerer/wizard spell)", "name" => "Spell Secret (4th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Spell Secret (5th sorcerer/wizard spell)", "name" => "Spell Secret (5th)" }
    ]
  },
  {
    name: "Master Specialist",
    key: "master_specialist",
    category: "Prestige",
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
    prerequisites: "Knowledge (arcana) 5 ranks, Spellcraft 5 ranks, Spell Focus (chosen school), specialist wizard capable of casting 2nd-level arcane spells",
    description: "Dedicated specialist wizard (10/10 spellcasting) who gains Skill Focus (Spellcraft), Greater Spell Focus, bonus specialist spell slots, and three unique Minor/Moderate/Major School Esoterica.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Skill Focus (Spellcraft) & Expanded Spellbook (1st)", "name" => "Skill Focus (Spellcraft) & Expanded Spellbook" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Greater Spell Focus (Bonus Feat)", "name" => "Greater Spell Focus" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Minor School Esoterica", "name" => "Minor School Esoterica" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Caster Level Increase (+1 CL for specialist school)", "name" => "Caster Level Increase +1" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Moderate School Esoterica", "name" => "Moderate School Esoterica" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Caster Level Increase (+2 CL for specialist school)", "name" => "Caster Level Increase +2" },
      { "level" => 10, "stat" => "specAbil", "value" => "Major School Esoterica (3/day)", "name" => "Major School Esoterica" }
    ]
  },
  {
    name: "Nightmare Spinner",
    key: "nightmare_spinner",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      bluff concentration craft disguise intimidate knowledge_arcana profession sense_motive spellcraft
    ],
    prerequisites: "Bluff 4 ranks, Intimidate 4 ranks, Sense Motive 4 ranks, ability to cast 3rd-level arcane spells (including at least one illusion and one fear spell)",
    description: "Terror-weaving illusionist (4/5 spellcasting) who is immune to fear, gains extra illusion spell slots, shakes foes with every illusion cast, and inflicts lethal nightmare phantasms.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Bonus Illusion Spell Slot/Level, Immunity to Fear, & Inspire Fear (1/day + Cha)", "name" => "Bonus Illusion Slots, Fear Immunity & Inspire Fear" },
      { "level" => 2, "stat" => "specAbil", "value" => "Nightmare Phantasm (free fear effect riders on illusion spells)", "name" => "Nightmare Phantasm" },
      { "level" => 3, "stat" => "specAbil", "value" => "Spirit Chill (2d6 nonlethal damage to shaken/frightened/panicked foes)", "name" => "Spirit Chill" },
      { "level" => 5, "stat" => "specAbil", "value" => "Deadly Nightmare (3/day, Phantasmal Killer effect on targets of illusions)", "name" => "Deadly Nightmare" }
    ]
  },
  {
    name: "Ultimate Magus",
    key: "ultimate_magus",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft decipher_script knowledge_arcana knowledge_planes profession spellcraft
    ],
    prerequisites: "Knowledge (arcana) 8 ranks, Spellcraft 8 ranks, any metamagic feat, ability to prepare and cast 1st-level arcane spells from a spellbook AND spontaneously cast 2nd-level arcane spells",
    description: "Wizard-sorcerer master (10/10 on one class and 7/10 on the other) who boosts caster level across both classes, shares spellbooks with spontaneous slots, and fuels metamagic with spell slots.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Arcane Spell Power (+1 CL for both arcane classes)", "name" => "Arcane Spell Power +1" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Expanded Spell Knowledge (1st)", "name" => "Expanded Spell Knowledge (1st)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Augmented Casting (sacrifice spell slot from one class to apply metamagic to the other)", "name" => "Augmented Casting" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Arcane Spell Power (+2 CL) & Expanded Spell Knowledge (2nd)", "name" => "Arcane Spell Power +2 & Expanded Knowledge (2nd)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Bonus Metamagic Feat (5th)", "name" => "Bonus Metamagic Feat (5th)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Expanded Spell Knowledge (3rd)", "name" => "Expanded Spell Knowledge (3rd)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Arcane Spell Power (+3 CL)", "name" => "Arcane Spell Power +3" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Expanded Spell Knowledge (4th)", "name" => "Expanded Spell Knowledge (4th)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Bonus Metamagic Feat (9th)", "name" => "Bonus Metamagic Feat (9th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Arcane Spell Power (+4 CL) & Expanded Spell Knowledge (5th)", "name" => "Arcane Spell Power +4 & Expanded Knowledge (5th)" }
    ]
  },
  {
    name: "Unseen Seer",
    key: "unseen_seer",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      bluff concentration decipher_script diplomacy disguise gather_information
      hide listen move_silently search sense_motive spellcraft spot
    ],
    prerequisites: "Hide 8 ranks, Search 8 ranks, Sense Motive 4 ranks, Spellcraft 4 ranks, Spot 8 ranks, ability to cast 1st-level arcane spells (at least two divinations)",
    description: "Arcane spy-diviner (10/10 spellcasting) who advances Sneak Attack (+1d6 to +4d6), learns cross-class divination spells via Advanced Learning, and shields their mind from enemy divinations.",
    features: [
      { "level" => 1,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Damage Bonus (+1d6 Sneak Attack)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Advanced Learning (1st Divination) & Silent Spell (Bonus Feat)", "name" => "Advanced Learning (1st) & Silent Spell" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Divination Spell Power (+1 CL divinations, -1 other schools)", "name" => "Divination Spell Power +1" },
      { "level" => 4,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Damage Bonus (+2d6 Sneak Attack)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Advanced Learning (2nd Divination) & Guarded Mind (permanent Nondetection)", "name" => "Advanced Learning (2nd) & Guarded Mind" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Divination Spell Power (+2 CL divinations, -2 other schools)", "name" => "Divination Spell Power +2" },
      { "level" => 7,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Damage Bonus (+3d6 Sneak Attack)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Advanced Learning (3rd Divination)", "name" => "Advanced Learning (3rd Divination)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Divination Spell Power (+3 CL divinations, -3 other schools)", "name" => "Divination Spell Power +3" },
      { "level" => 10, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Damage Bonus (+4d6 Sneak Attack) & Detonate Device" }
    ]
  },
  {
    name: "Wild Soul",
    key: "wild_soul",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft disguise handle_animal knowledge_arcana
      knowledge_nature knowledge_planes listen perform profession sense_motive
      spellcraft spot survival
    ],
    prerequisites: "Any nonlawful alignment, Knowledge (arcana) 4 ranks, Knowledge (nature) 8 ranks, ability to cast 2nd-level arcane spells",
    description: "Fey-bonded arcanist (9/10 spellcasting) who pledges to either the Seelie or Unseelie Court, adds fey summoning and nature spells spontaneously, gains DR/cold iron, and transforms into a Fey.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Fey Pledge (Seelie or Unseelie) & Spontaneous Summoning", "name" => "Fey Pledge & Spontaneous Summoning" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Wild Magic (+1 CL enchantment/illusion/summoning)", "name" => "Wild Magic" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Fey Resistance (+4 saves vs enchantment & Damage Reduction 2/cold iron)", "name" => "Fey Resistance & DR 2/cold iron" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Woodland Stride", "name" => "Woodland Stride" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Damage Reduction 4/cold iron", "name" => "Damage Reduction 4/cold iron" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Trackless Step", "name" => "Trackless Step" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Damage Reduction 6/cold iron", "name" => "Damage Reduction 6/cold iron" },
      { "level" => 10, "stat" => "specAbil", "value" => "Fey Transformation (Fey type, Low-Light Vision, DR 10/cold iron)", "name" => "Fey Transformation" }
    ]
  }
]

CharacterClassSeeder.seed_book("Complete Mage", complete_mage_classes)
