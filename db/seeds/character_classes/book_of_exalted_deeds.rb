# db/seeds/character_classes/book_of_exalted_deeds.rb
book_of_exalted_deeds_classes = [
  {
    name: "Anointed Knight",
    key: "anointed_knight",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft diplomacy heal intimidate jump
      knowledge_arcana knowledge_religion ride swim
    ],
    prerequisites: "Any good alignment, BAB +5, Craft (alchemy) 5 ranks, Ancestral Relic, Iron Will, any exalted feat",
    description: "Alchemically anointed paladin-warrior with full BAB and d10 Hit Dice who enhances an Ancestral Relic weapon, distills sacred body oils for natural armor and ability boosts, and gains bonus exalted feats.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Ancestral Weapon Enhancement (+1) & Anoint Self (1st — +1 natural armor / +2 ability)", "name" => "Ancestral Weapon & Anoint Self (1st)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Bonus Exalted Feat (2nd)", "name" => "Bonus Exalted Feat (2nd)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Anoint Ancestral Weapon (1st special property)", "name" => "Anoint Ancestral Weapon (1st)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Anoint Self (2nd — DR 3/evil or +2 saves)", "name" => "Anoint Self (2nd)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Bonus Exalted Feat (5th)", "name" => "Bonus Exalted Feat (5th)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Anoint Ancestral Weapon (2nd special property)", "name" => "Anoint Ancestral Weapon (2nd)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Anoint Self (3rd — Fast Healing 1 or energy resistance)", "name" => "Anoint Self (3rd)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Bonus Exalted Feat (8th)", "name" => "Bonus Exalted Feat (8th)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Anoint Ancestral Weapon (3rd special property)", "name" => "Anoint Ancestral Weapon (3rd)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Anoint Self (4th) & Supreme Ancestral Weapon", "name" => "Anoint Self (4th)" }
    ]
  },
  {
    name: "Apostle of Peace",
    key: "apostle_of_peace",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal knowledge_religion profession sense_motive spellcraft
    ],
    prerequisites: "Any good alignment, Concentration 10 ranks, Diplomacy 6 ranks, Sacred Vow, Vow of Nonviolence, Vow of Peace, Vow of Poverty",
    description: "Pacifist saint with accelerated 1st- to 9th-level divine spellcasting (Wis-based) who calms violent mobs with a touch, projects an Aura of Peace, turns undead, and pacifies enemies across the battlefield.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Accelerated 1st–9th Divine Casting, Aura of Peace (+2 deflection AC), & Turn Undead", "name" => "Accelerated Divine Casting & Aura of Peace" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Pacifying Touch (at will — Calm Emotions on touch)", "name" => "Pacifying Touch" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Censure Fiends (turn/destroy evil outsiders as undead)", "name" => "Censure Fiends" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Master's Touch (Mass Calm Emotions / Sanctuary aura)", "name" => "Master's Touch" },
      { "level" => 9,  "stat" => "specAbil", "value" => "9th-Level Divine Spells", "name" => "9th-Level Divine Spells" },
      { "level" => 10, "stat" => "specAbil", "value" => "Divine Emissary (Outsider type, native, DR 10/evil, Tongues)", "name" => "Divine Emissary" }
    ]
  },
  {
    name: "Beloved of Valarian",
    key: "beloved_of_valarian",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      climb concentration craft diplomacy handle_animal heal jump
      knowledge_nature listen ride sense_motive spot survival swim
    ],
    prerequisites: "Female, Any good alignment, Patron: Valarian, BAB +7, Handle Animal 5 ranks, Knowledge (nature) 3 ranks, Ride 5 ranks, Mounted Combat, Sacred Vow, Vow of Chastity",
    description: "Unicorn-mounted sylvan maiden-warrior with full BAB, d10 Hit Dice, and independent 1st- to 4th-level ranger/druid divine spells who bonds a Celestial Unicorn companion and channels Healing Touch.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Call Unicorn (Celestial Unicorn mount) & Valarian's Blessing (+2 Handle Animal/Ride/Wild Empathy)", "name" => "Call Unicorn & Valarian's Blessing" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Healing Touch (Cure Moderate Wounds / Neutralize Poison 1/day)", "name" => "Healing Touch" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Forest Stride (Woodland Stride & Trackless Step)", "name" => "Forest Stride" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Horn of Valarian (melee weapons count as good-aligned & ghost touch)", "name" => "Horn of Valarian" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Magic Circle against Evil (continuous aura)", "name" => "Magic Circle against Evil" },
      { "level" => 10, "stat" => "specAbil", "value" => "Celestial Charge (x3/x4 lance damage + blinding radiance) & Timeless Body", "name" => "Celestial Charge & Timeless Body" }
    ]
  },
  {
    name: "Celestial Mystic",
    key: "celestial_mystic",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy knowledge_arcana knowledge_planes
      knowledge_religion profession spellcraft
    ],
    prerequisites: "Any good alignment, Knowledge (arcana) 8 ranks, Knowledge (the planes) 8 ranks, Knowledge (religion) 8 ranks, Sacred Vow, Servant of the Heavens, Vow of Abstinence, ability to cast 4th-level arcane or divine spells",
    description: "Archon-enlightened spellcaster (10/10 arcane or divine spellcasting) who ascends through the Seven Heavens of Mount Celestia—gaining celestial resistances, bonus exalted feats, and Holy Aura.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Blessing of the Silver Sea (+2 saves vs evil) & Bonus Exalted Feat (1st)", "name" => "Blessing of the Silver Sea & Bonus Feat" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Celestial Sight (Darkvision 60 ft. & Detect Evil at will)", "name" => "Celestial Sight" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Exalted Spell Power (+1 CL/DC on good/sanctified spells)", "name" => "Exalted Spell Power (+1)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Bonus Exalted Feat (4th) & Resistance to Acid/Cold/Electricity 10", "name" => "Bonus Feat & Energy Resistance 10" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Exalted Spell Power (+2 CL/DC) & Celestial Wings (Fly 60 ft., good)", "name" => "Exalted Spell Power (+2) & Wings" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Bonus Exalted Feat (7th)", "name" => "Bonus Exalted Feat (7th)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Holy Aura (1/day)", "name" => "Holy Aura (1/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Celestial Apotheosis (Outsider type, DR 10/evil, SR 15 + class level)", "name" => "Celestial Apotheosis" }
    ]
  },
  {
    name: "Champion of Gwynharwyf",
    key: "champion_of_gwynharwyf",
    category: "Prestige",
    hit_die: 12,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      climb concentration craft handle_animal intimidate jump
      knowledge_planes knowledge_religion listen ride survival swim
    ],
    prerequisites: "Chaotic Good, Patron: Gwynharwyf, BAB +6, Intimidate 9 ranks, Knight of Stars, Righteous Wrath, Rage class feature",
    description: "Eladrin-blessed holy berserker with d12 Hit Dice, full BAB, and independent 1st- to 4th-level divine spells who casts spells while raging (Furious Casting), smites evil, and radiates celestial fury.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Detect Evil (at will), Furious Casting (cast spells while raging), & Rage Stack", "name" => "Furious Casting & Rage Stack" },
      { "level" => 2,  "stat" => "divine_grace", "value" => 1, "name" => "Divine Grace (+Cha to Saves) & Smite Evil (1/day)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Aura of Courage & Fearless", "name" => "Aura of Courage & Fearless" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Damage Reduction 2/evil (stacks with Barbarian DR)", "name" => "Damage Reduction 2/evil" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Smite Evil (2/day) & Resist Evil (+4 saves vs evil spells/SLAs)", "name" => "Smite Evil (2/day) & Resist Evil" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Damage Reduction 4/evil", "name" => "Damage Reduction 4/evil" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Smite Evil (3/day) & Celestial Radiance (blinding light aura)", "name" => "Smite Evil (3/day) & Celestial Radiance" },
      { "level" => 10, "stat" => "specAbil", "value" => "Eladrin Apotheosis (Outsider type, DR 6/evil, immunity to electricity/petrification)", "name" => "Eladrin Apotheosis" }
    ]
  },
  {
    name: "Defender of Sealtiel",
    key: "defender_of_sealtiel",
    category: "Prestige",
    hit_die: 12,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft diplomacy heal intimidate jump
      knowledge_planes knowledge_religion listen ride sense_motive spot
    ],
    prerequisites: "Lawful Good, Patron: Sealtiel, BAB +7, Listen 2 ranks, Sense Motive 2 ranks, Spot 2 ranks, Combat Reflexes, Diehard, Endurance, Servant of the Heavens",
    description: "Unbreakable celestial bulwark with d12 Hit Dice and full BAB who enters a Defensive Stance, projects a 10-ft. Magic Circle against Evil, shields adjacent allies, and reflects harm.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Defensive Stance (1/day) & Magic Circle against Evil (continuous 10-ft. aura)", "name" => "Defensive Stance (1/day) & Magic Circle" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Shield Other (at will on adjacent ally) & Glorious Recovery (Fast Healing 1)", "name" => "Shield Other & Glorious Recovery" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Defensive Stance (2/day) & Bulwark of Faith (immobile & +4 AC)", "name" => "Defensive Stance (2/day) & Bulwark" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Defensive Stance (3/day) & Damage Reduction 2/evil", "name" => "Defensive Stance (3/day) & DR 2/evil" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Defensive Stance (4/day) & Sanctuary of Sealtiel", "name" => "Defensive Stance (4/day) & Sanctuary" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Defensive Stance (5/day) & Damage Reduction 4/evil", "name" => "Defensive Stance (5/day) & DR 4/evil" },
      { "level" => 10, "stat" => "specAbil", "value" => "Warden of Celestia (Outsider type, DR 6/evil, immunity to fear/poison/petrification)", "name" => "Warden of Celestia" }
    ]
  },
  {
    name: "Emissary of Barachiel",
    key: "emissary_of_barachiel",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      bluff concentration craft diplomacy gather_information intimidate
      knowledge_arcana knowledge_planes knowledge_religion listen perform
      profession sense_motive speak_language spellcraft spot
    ],
    prerequisites: "Lawful Good, Patron: Barachiel, Diplomacy 8 ranks, Perform (oratory or sing) 8 ranks, Sense Motive 4 ranks, Servant of the Heavens, Words of Creation",
    description: "Celestial herald and evangelist (5/10 arcane or divine spellcasting) who speaks the Words of Creation to redeem evil foes, stacks Bardic Music, and unleashes trumpet-blast sonic waves.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Bardic Music Stack & Calling (redeem evil creatures via Perform/Diplomacy)", "name" => "Bardic Music Stack & Calling" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Celestial Tongue (Tongues at will) & Herald's Voice (+4 Diplomacy/Intimidate)", "name" => "Celestial Tongue & Herald's Voice" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Words of Redemption (convert evil foes to good alignment)", "name" => "Words of Redemption" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Trumpet Blast (1/day, 30-ft. sonic cone stun + damage)", "name" => "Trumpet Blast" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Aura of Majesty (+4 deflection AC & Sanctuary aura)", "name" => "Aura of Majesty" },
      { "level" => 10, "stat" => "specAbil", "value" => "Herald of Celestia (Outsider type, Fly 60 ft., Holy Word 1/day)", "name" => "Herald of Celestia" }
    ]
  },
  {
    name: "Exalted Arcanist",
    key: "exalted_arcanist",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy knowledge_arcana knowledge_planes
      knowledge_religion profession sense_motive spellcraft
    ],
    prerequisites: "Any good alignment, Knowledge (arcana) 6 ranks, Knowledge (religion) 4 ranks, Consecrate Spell, Purify Spell, ability to spontaneously cast 3rd-level arcane spells",
    description: "Celestial sorcerer-mystic (5/5 arcane spellcasting) who spontaneously casts all Sanctified Spells as a sorcerer, gains free Consecrate/Purify metamagic, and adds celestial spells to their repertoire.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Sanctified Spells (add all Sanctified Spells to spontaneous spells known)", "name" => "Sanctified Spells Access" },
      { "level" => 2, "stat" => "specAbil", "value" => "Consecrated Casting (apply Consecrate Spell without raising spell level)", "name" => "Consecrated Casting" },
      { "level" => 3, "stat" => "specAbil", "value" => "Bonus Exalted Feat (3rd)", "name" => "Bonus Exalted Feat (3rd)" },
      { "level" => 4, "stat" => "specAbil", "value" => "Purified Casting (apply Purify Spell without raising spell level)", "name" => "Purified Casting" },
      { "level" => 5, "stat" => "specAbil", "value" => "Exalted Awakening (+2 CL/DC on good/sanctified spells & Celestial Familiar)", "name" => "Exalted Awakening" }
    ]
  },
  {
    name: "Fist of Raziel",
    key: "fist_of_raziel",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft diplomacy heal jump
      knowledge_planes knowledge_religion ride sense_motive
    ],
    prerequisites: "Lawful Good, Patron: Raziel, BAB +6, Diplomacy 5 ranks, Knowledge (religion) 5 ranks, Power Attack, Servant of the Heavens, ability to cast Divine Favor",
    description: "Crusading archon-knight (9/10 divine spellcasting) with full BAB and d10 Hit Dice who supercharges Smite Evil with Sanctify Martial Strike, chain-smites nearby fiends, and wields a permanent Holy weapon.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Magic Circle against Evil (continuous) & Smite Evil (1/day — Good-Aligned Smite)", "name" => "Magic Circle & Good-Aligned Smite" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Sanctify Martial Strike (Bonus Feat — +1d6/+1d8 vs evil/outsiders)", "name" => "Sanctify Martial Strike" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Smite Evil (2/day — Confirming Smite, auto-confirm criticals on smite)", "name" => "Smite Evil (Confirming Smite)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Smite Evil (3/day — Fiendsmite, +2d6/+2d8 vs evil outsiders)", "name" => "Smite Evil (Fiendsmite)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Smite Evil (4/day — Chain Smite, arc holy lightning to secondary targets)", "name" => "Smite Evil (Chain Smite)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Smite Evil (5/day — Holy Smite, +2d6 holy damage & blind evil foes)", "name" => "Smite Evil (Holy Smite)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Holy Martial Strike (all held weapons permanently gain Holy property +2d6 vs evil)", "name" => "Holy Martial Strike" }
    ]
  },
  {
    name: "Initiate of Pistis Sophia",
    key: "initiate_of_pistis_sophia",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb concentration diplomacy escape_artist hide jump
      knowledge_arcana knowledge_planes knowledge_religion listen
      move_silently perform profession sense_motive spot swim tumble
    ],
    prerequisites: "Lawful Good, Patron: Pistis Sophia, Concentration 8 ranks, Knowledge (religion) 4 ranks, Sacred Vow, Servant of the Heavens, Vow of Obedience, Vow of Poverty, Improved Unarmed Strike, Stunning Fist, Evasion",
    description: "Ascetic celestial monk who stacks levels for monk AC, unarmed strike, and speed while channeling Sacred Flame strikes, Smite Evil, Detect Evil, and Mystic Union.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Monk Abilities Stack, Detect Evil (at will), & Sacred Flame (+1d6/+2d6 holy fire on unarmed strikes)", "name" => "Monk Stack, Detect Evil & Sacred Flame" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Smite Evil (1/day, +Cha attack, +class level damage) & Bonus Exalted Feat", "name" => "Smite Evil (1/day) & Bonus Feat" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Uncanny Dodge", "name" => "Uncanny Dodge" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Smite Evil (2/day) & Improved Uncanny Dodge", "name" => "Smite Evil (2/day) & Improved Uncanny Dodge" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Fist of the Heavens (+2 DC on Stunning Fist & Quivering Palm vs evil)", "name" => "Fist of the Heavens" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Smite Evil (3/day) & Bonus Exalted Feat", "name" => "Smite Evil (3/day) & Bonus Feat" },
      { "level" => 10, "stat" => "specAbil", "value" => "Mystic Union (Outsider type, DR 10/evil, Tongues)", "name" => "Mystic Union" }
    ]
  },
  {
    name: "Lion of Talisid",
    key: "lion_of_talisid",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb concentration craft diplomacy handle_animal heal hide
      jump knowledge_nature knowledge_planes listen move_silently
      profession ride spellcraft spot survival swim
    ],
    prerequisites: "Neutral Good, Patron: Talisid, BAB +4, Knowledge (nature) 9 ranks, Survival 9 ranks, Favored of the Companions, Animal Companion class feature, ability to summon nature's ally II",
    description: "Guardinal-blessed druid/ranger champion (10/10 divine spellcasting) who stacks levels for Animal Companion and Wild Shape, gains Scent and Pounce, and unleashes Leonal's Roar.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Animal Companion Stack & Exalted Companion (grant Celestial template to companion)", "name" => "Animal Companion Stack & Exalted Companion" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Scent & Lion's Swiftness (+10 ft. land speed)", "name" => "Scent & Lion's Swiftness" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Wild Shape Stack (unlocks Wild Shape at 3rd level if not already possessed)", "name" => "Wild Shape Stack" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Lion's Pounce (full attack on a charge in any form)", "name" => "Lion's Pounce" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Immunity to Fear & Resistance to Electricity 10", "name" => "Fear Immunity & Electricity Resistance 10" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Leonal's Roar (1/day, Holy Word + 2d6 sonic roar)", "name" => "Leonal's Roar" },
      { "level" => 10, "stat" => "specAbil", "value" => "Guardinal Apotheosis (Outsider type, DR 10/evil and silver, Lay on Hands)", "name" => "Guardinal Apotheosis" }
    ]
  },
  {
    name: "Prophet of Erathaol",
    key: "prophet_of_erathaol",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy knowledge_arcana knowledge_history
      knowledge_planes knowledge_religion profession sense_motive spellcraft
    ],
    prerequisites: "Lawful Good, Patron: Erathaol, Knowledge (arcana) 10 ranks, Knowledge (the planes) 10 ranks, Knowledge (religion) 10 ranks, Sacred Vow, Servant of the Heavens, Vow of Chastity, ability to cast 4th-level divination spells",
    description: "Seer-archmage of Mount Celestia (10/10 arcane or divine spellcasting) who channels Ecstatic Revelations, gains Foresight and True Seeing, and peers into celestial omniscience.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Ecstatic Revelation (1st — Divination / Commune insight)", "name" => "Ecstatic Revelation (1st)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Divine Lore (+2 Knowledge/Sense Motive) & Bonus Exalted Feat (2nd)", "name" => "Divine Lore & Bonus Feat" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Ecstatic Revelation (2nd — True Seeing 1/day)", "name" => "Ecstatic Revelation (2nd)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Ecstatic Revelation (3rd — Vision / Legend Lore at will)", "name" => "Ecstatic Revelation (3rd)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Bonus Exalted Feat (6th)", "name" => "Bonus Exalted Feat (6th)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Ecstatic Revelation (4th — Foresight 1/day)", "name" => "Ecstatic Revelation (4th)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Ecstatic Revelation (5th — Discern Location 1/day)", "name" => "Ecstatic Revelation (5th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Archon Apotheosis (Outsider type, DR 10/evil, Tongues, Blindsight 60 ft.)", "name" => "Archon Apotheosis" }
    ]
  },
  {
    name: "Risen Martyr",
    key: "risen_martyr",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft diplomacy heal intimidate knowledge_planes
      knowledge_religion listen sense_motive spot
    ],
    prerequisites: "Any good alignment, Charisma 15+, Nimbus of Light, any other exalted feat, must have died a martyr's death for a righteous cause (0th level becomes Risen Martyr 1)",
    description: "Deathless celestial saint returned from martyrdom who gains the Deathless type, adds Charisma to AC as a deflection bonus, radiates blinding holy light, and ascends to the Upper Planes at 10th level.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Deathless Type (immune to death effects/energy drain/critting), Charisma Deflection AC (+Cha), & Nimbus of Light", "name" => "Deathless Type & +Cha Deflection AC" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Spiritual Body (immune to poison/disease/sleep/paralysis) & Daylight (at will)", "name" => "Spiritual Body & Daylight" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Holy Touch (+1d6/+1d8 holy damage on melee/unarmed attacks) & Bonus Exalted Feat", "name" => "Holy Touch & Bonus Feat" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Damage Reduction 5/evil & Magic Circle against Evil (continuous)", "name" => "DR 5/evil & Magic Circle" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Celestial Wings (Fly 60 ft., good) & Bonus Exalted Feat", "name" => "Celestial Wings & Bonus Feat" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Damage Reduction 10/evil & Holy Aura (1/day)", "name" => "DR 10/evil & Holy Aura" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Bonus Exalted Feat (9th)", "name" => "Bonus Exalted Feat (9th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Final Ascension (complete earthly mission and ascend to eternal reward in Upper Planes)", "name" => "Final Ascension" }
    ]
  },
  {
    name: "Sentinel of Bharrai",
    key: "sentinel_of_bharrai",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy handle_animal knowledge_arcana
      knowledge_nature knowledge_planes listen profession spellcraft spot survival
    ],
    prerequisites: "Any good alignment, Patron: Bharrai, Knowledge (arcana) 8 ranks, Knowledge (nature) 8 ranks, Sacred Vow, Vow of Obedience, ability to cast 3rd-level arcane spells",
    description: "Ursinal-blessed arcane guardian of nature (10/10 arcane spellcasting) who tracks across wilderness, transforms into a Great Bear at will, calls lightning storms, and commands Quickened Call Lightning.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Nature's Wrath (+2 CL/DC vs despoilers) & Track (Bonus Feat)", "name" => "Nature's Wrath & Track" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Bear Shape (transform into Black or Brown Bear at will)", "name" => "Bear Shape" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Energy Resistance 10 (Cold & Electricity)", "name" => "Cold & Electricity Resistance 10" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Ursinal's Call (Call Lightning 1/day + summon celestial bears)", "name" => "Ursinal's Call" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Dire Bear Shape (transform into Dire Bear at will)", "name" => "Dire Bear Shape" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Quickened Call Lightning (call lightning bolt as swift action)", "name" => "Quickened Call Lightning" },
      { "level" => 10, "stat" => "specAbil", "value" => "Ursinal Apotheosis (Outsider type, DR 10/evil and silver, Control Weather 1/day)", "name" => "Ursinal Apotheosis" }
    ]
  },
  {
    name: "Slayer of Domiel",
    key: "slayer_of_domiel",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      balance bluff climb disguise escape_artist gather_information hide
      intimidate jump knowledge_planes knowledge_religion listen
      move_silently open_lock search sense_motive spot swim tumble
    ],
    prerequisites: "Lawful Good, Patron: Domiel, Hide 8 ranks, Move Silently 8 ranks, Tumble 4 ranks, Sanctify Martial Strike, Servant of the Heavens, Sneak Attack +3d6",
    description: "Holy shadow-assassin of Mount Celestia with independent 1st- to 4th-level divine spells who executes sanctified Death Attacks against irredeemable evil, detects evil at will, and gains Divine Grace.",
    features: [
      { "level" => 1,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Death Attack (Sanctified), Detect Evil, & Sneak Attack +1d6" },
      { "level" => 2,  "stat" => "divine_grace", "value" => 1, "name" => "Divine Grace (+Cha to Saves) & Touch of Golden Ice (Bonus Feat)" },
      { "level" => 3,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Improved Uncanny Dodge", "name" => "Improved Uncanny Dodge" },
      { "level" => 5,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Freedom of Movement (1/day)", "name" => "Freedom of Movement" },
      { "level" => 7,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +4d6" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Hide in Plain Sight", "name" => "Hide in Plain Sight" },
      { "level" => 9,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +5d6" },
      { "level" => 10, "stat" => "specAbil", "value" => "Holy Execution (Death Attack DC +2 & slays evil outsiders/undead)", "name" => "Holy Execution" }
    ]
  },
  {
    name: "Troubadour of Stars",
    key: "troubadour_of_stars",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb concentration craft decipher_script diplomacy
      disguise escape_artist gather_information hide jump knowledge_arcana
      knowledge_history knowledge_planes knowledge_religion listen
      move_silently perform profession sense_motive sleight_of_hand
      speak_language spellcraft spot swim tumble use_magic_device
    ],
    prerequisites: "Chaotic Good, Patron: Morwel, Perform (any) 9 ranks, Knight of Stars, Words of Creation, Bardic Music, ability to cast 1st-level arcane spells",
    description: "Eladrin star-minstrel (8/10 arcane spellcasting) who stacks levels for Bardic Music, speaks the Words of Creation to unleash radiant celestial songs, and transforms into a luminous Eladrin.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Bardic Music Stack & Song of the Celestial Choir (+2 morale saves & sacred AC)", "name" => "Song of the Celestial Choir" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Eladrin Sight (Darkvision 60 ft. & Low-Light Vision) & Bonus Exalted Feat (2nd)", "name" => "Eladrin Sight & Bonus Feat" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Song of Radiance (Daylight aura dealing 1d6/2 levels damage to evil/undead)", "name" => "Song of Radiance" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Bonus Exalted Feat (6th) & Starlight Step (Dimension Door 1/day)", "name" => "Bonus Feat & Starlight Step" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Song of Freedom & Holy Word (1/day via Perform check)", "name" => "Song of Freedom & Holy Word" },
      { "level" => 10, "stat" => "specAbil", "value" => "Eladrin Apotheosis (Outsider type, DR 10/evil and cold iron, Tongues, Incorporeal Globe form)", "name" => "Eladrin Apotheosis" }
    ]
  }
]

CharacterClassSeeder.seed_book("Book of Exalted Deeds", book_of_exalted_deeds_classes)
