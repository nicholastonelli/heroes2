# db/seeds/character_classes/libris_mortis.rb
libris_mortis_classes = [
  {
    name: "Death's Chosen",
    key: "deaths_chosen",
    category: "Prestige",
    hit_die: 12,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb craft handle_animal intimidate jump knowledge_religion ride swim
    ],
    prerequisites: "BAB +5, Knowledge (religion) 2 ranks, Great Fortitude, Toughness, must be a living creature willingly bound to serve an intelligent undead master",
    description: "Sworn mortal champion of an undead lord with d12 Hit Dice and full BAB who gains immunity to fear, death effects, and energy drain while sharing a telepathic bond with their undead master.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Fearless (immunity to fear), Master's Bond (+2 Str/Con within 60 ft. of master), & Sense Undead", "name" => "Fearless, Master's Bond & Sense Undead" },
      { "level" => 2, "stat" => "specAbil", "value" => "Share Undead Traits (immunity to sleep, stunning, paralysis, and poison)", "name" => "Share Undead Traits" },
      { "level" => 3, "stat" => "specAbil", "value" => "Negative Energy Affinity (healed by negative energy, harmed by positive energy)", "name" => "Negative Energy Affinity" },
      { "level" => 4, "stat" => "specAbil", "value" => "Undead Apotheosis (immunity to death effects, ability drain, and energy drain)", "name" => "Undead Apotheosis" },
      { "level" => 5, "stat" => "specAbil", "value" => "Lifesense (60 ft.) & Deathless Vigor (+20 bonus HP & Rise as Undead upon death)", "name" => "Lifesense & Deathless Vigor" }
    ]
  },
  {
    name: "Dirgesinger",
    key: "dirgesinger",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      appraise balance bluff climb concentration craft decipher_script diplomacy
      disguise escape_artist gather_information hide jump knowledge_arcana
      knowledge_history knowledge_religion listen move_silently perform
      profession sense_motive sleight_of_hand spellcraft spot swim tumble use_magic_device
    ],
    prerequisites: "Any non-good alignment, Knowledge (religion) 4 ranks, Perform (any) 8 ranks, Requiem, Bardic Music class feature",
    description: "Macabre minstrel of sorrow and death who stacks levels for Bardic Music and weaves haunting Dirgesongs (Song of Grief, Song of Bolstering, Song of Horror, and Song of Awakening to animate corpses).",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Bardic Music Stack & Song of Sorrow (-2 enemy Will saves and attacks)", "name" => "Song of Sorrow" },
      { "level" => 2, "stat" => "specAbil", "value" => "Song of Bolstering (grant undead allies turn resistance +4 and temp HP)", "name" => "Song of Bolstering" },
      { "level" => 3, "stat" => "specAbil", "value" => "Song of Grief (inflict confusion/nausea via mournful dirge)", "name" => "Song of Grief" },
      { "level" => 4, "stat" => "specAbil", "value" => "Song of Horror (cause enemies to flee in panic)", "name" => "Song of Horror" },
      { "level" => 5, "stat" => "specAbil", "value" => "Song of Awakening (animate nearby corpses as undead warriors while singing)", "name" => "Song of Awakening" }
    ]
  },
  {
    name: "Lifedrinker",
    key: "lifedrinker",
    category: "Prestige",
    hit_die: 12,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      bluff climb concentration craft diplomacy escape_artist hide intimidate
      jump knowledge_arcana knowledge_religion listen move_silently search
      sense_motive spellcraft spot swim
    ],
    prerequisites: "Any evil alignment, Vampire or Vampire Spawn (or creature with Energy Drain / Blood Drain special attack), Great Fortitude, Improved Grapple",
    description: "Apex vampiric predator (5/10 arcane or divine spellcasting) who hoards drained life-force in a Lifewell pool to empower physical stats, heal wounds, and unleash devastating Greater Energy Drain.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Lifewell (store drained blood/levels as life points) & Enhanced Blood Drain", "name" => "Lifewell & Enhanced Blood Drain" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Lifewell Healing (spend life points to fast heal damage)", "name" => "Lifewell Healing" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Lifewell Boost (+4 Str, Dex, or Cha for 1 minute)", "name" => "Lifewell Boost" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Greater Energy Drain (+1 additional negative level drained)", "name" => "Greater Energy Drain" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Lifewell Metamagic (empower/maximize spells using drained life points)", "name" => "Lifewell Metamagic" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Daylight Endurance (resist sunlight vulnerability)", "name" => "Daylight Endurance" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Unholy Toughness (+Cha bonus HP per HD)", "name" => "Unholy Toughness" },
      { "level" => 10, "stat" => "specAbil", "value" => "Lord of the Undead (turn resistance +4 & Dominate at will)", "name" => "Lord of the Undead" }
    ]
  },
  {
    name: "Lurking Terror",
    key: "lurking_terror",
    category: "Prestige",
    hit_die: 12,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      balance climb disable_device disguise escape_artist hide intimidate
      jump listen move_silently open_lock search sense_motive spot tumble
    ],
    prerequisites: "Undead type, Hide 8 ranks, Move Silently 8 ranks, Alertness, Improved Initiative",
    description: "Stalking undead assassin who slips unseen through shadows, hides in plain sight, phases through walls, and strikes unsuspecting mortals with Sneak Attack.",
    features: [
      { "level" => 1, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6 & Improved Darkvision (+30 ft.)" },
      { "level" => 2, "stat" => "specAbil", "value" => "Hide in Plain Sight (in any shadowy illumination)", "name" => "Hide in Plain Sight" },
      { "level" => 3, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6 & Silent Movement (no penalty moving at full speed)" },
      { "level" => 4, "stat" => "specAbil", "value" => "Lifesense (60 ft. — detect living creatures effortlessly)", "name" => "Lifesense" },
      { "level" => 5, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6 & Ghostly Step (incorporeal phase 1/day)" }
    ]
  },
  {
    name: "Master of Radiance",
    key: "master_of_radiance",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal knowledge_nature knowledge_religion spellcraft
    ],
    prerequisites: "Any good alignment, Knowledge (nature) 4 ranks, Knowledge (religion) 8 ranks, ability to cast Daylight (or Sun domain)",
    description: "Solar-blessed druid or cleric (4/5 divine spellcasting) who projects a blinding Radiant Aura, turns/destroys undead with solar fire, and unleashes Searing Light beams.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Radiant Aura (1/day — 30-ft. Daylight aura dealing 1d6/level damage to undead) & Turn Undead", "name" => "Radiant Aura & Turn Undead" },
      { "level" => 2, "stat" => "specAbil", "value" => "Searing Light (at will during Radiant Aura)", "name" => "Searing Light" },
      { "level" => 3, "stat" => "specAbil", "value" => "Beam of Sunlight (line of searing solar energy)", "name" => "Beam of Sunlight" },
      { "level" => 4, "stat" => "specAbil", "value" => "Blinding Brilliance (blind evil/undead foes in aura)", "name" => "Blinding Brilliance" },
      { "level" => 5, "stat" => "specAbil", "value" => "Sunburst (1/day) & Radiant Aura (3/day)", "name" => "Sunburst & Radiant Aura (3/day)" }
    ]
  },
  {
    name: "Master Shroud",
    key: "master_shroud",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft hide intimidate knowledge_arcana knowledge_religion
      move_silently profession spellcraft
    ],
    prerequisites: "Any nongood alignment, Concentration 5 ranks, Knowledge (religion) 8 ranks, Spell Focus (necromancy), Rebuke Undead, ability to cast 2nd-level divine spells",
    description: "Incorporeal-undead summoner (9/10 divine spellcasting) who calls forth Shadows, Wraiths, Spectres, and Dread Wraiths via Rebuke Undead attempts and gains incorporeal sight.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Extra Rebuke, Rebuke Undead Stack, & Summon Undead I (Shadow)", "name" => "Summon Undead I (Shadow)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Ghost Touch (strike incorporeal creatures normally) & See Invisibility", "name" => "Ghost Touch & See Invisibility" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Summon Undead II (Wraith)", "name" => "Summon Undead II (Wraith)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Summon Undead III (Spectre) & Undead Sight", "name" => "Summon Undead III (Spectre)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Summon Undead IV (Greater Shadow)", "name" => "Summon Undead IV (Greater Shadow)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Summon Undead V (Dread Wraith)", "name" => "Summon Undead V (Dread Wraith)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Incorporeal Form (become incorporeal for 10 rounds/day)", "name" => "Incorporeal Form" }
    ]
  },
  {
    name: "Pale Master",
    key: "pale_master",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy disguise knowledge_arcana knowledge_religion
      listen profession sense_motive spellcraft spot
    ],
    prerequisites: "Any non-good alignment, Knowledge (religion) 4 ranks, Spell Focus (necromancy), ability to cast 3rd-level arcane spells",
    description: "Arcane necromancer (9/10 arcane spellcasting) who replaces an arm with a skeletal Undead Graft, commands an undead cohort, animates minions without material components, and gains undead immunities.",
    features: [
      { "level" => 1,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Bone Skin (+1 Natural Armor) & Animate Dead (1/day, no material cost)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Darkvision 60 ft. & Undead Graft (Paralyzing Touch 1/day)", "name" => "Darkvision & Undead Graft" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Deathless Vigor (+4/+8/+12/+16 bonus HP) & Undead Cohort", "name" => "Deathless Vigor & Undead Cohort" },
      { "level" => 4,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Bone Skin (+2 Natural Armor) & Undead Graft (Weakening Touch)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Summon Undead (1/day)", "name" => "Summon Undead (1/day)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Undead Graft (Degenerating Touch — 1d4 Con drain) & Tough as Bone (immune to disease/poison/sleep/paralysis)", "name" => "Degenerating Touch & Tough as Bone" },
      { "level" => 7,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Bone Skin (+3 Natural Armor)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Undead Graft (Destructive Touch — 1d4 negative levels)", "name" => "Destructive Touch" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Greater Animate Dead (Create Undead / Create Greater Undead 1/day)", "name" => "Greater Animate Dead" },
      { "level" => 10, "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Deathless Mastery (immune to crits/sneak attacks/death effects) & Bone Skin (+4)" }
    ]
  },
  {
    name: "Sacred Purifier",
    key: "sacred_purifier",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal knowledge_arcana knowledge_religion
      profession sense_motive spellcraft
    ],
    prerequisites: "Any good alignment, Knowledge (religion) 8 ranks, Extra Turning, Turn Undead, ability to cast 2nd-level divine spells",
    description: "Radiant undead destroyer (4/5 divine spellcasting) who blasts undead with Positive Energy Bursts, radiates an anti-undead Consecrate aura, and heals allies simultaneously.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Positive Energy Burst (expend 2 turns for 1d6/level AoE) & Turn Undead Stack", "name" => "Positive Energy Burst & Turn Stack" },
      { "level" => 2, "stat" => "specAbil", "value" => "Ward Against Undead (+4 sacred AC/saves vs undead)", "name" => "Ward Against Undead" },
      { "level" => 3, "stat" => "specAbil", "value" => "Purifying Light (Positive Energy Burst also heals living allies)", "name" => "Purifying Light" },
      { "level" => 4, "stat" => "specAbil", "value" => "Death Ward (1/day)", "name" => "Death Ward" },
      { "level" => 5, "stat" => "specAbil", "value" => "Greater Positive Energy Burst (1d8/level damage & auto-destroy weakened undead)", "name" => "Greater Positive Energy Burst" }
    ]
  },
  {
    name: "True Necromancer",
    key: "true_necromancer",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft decipher_script knowledge_arcana knowledge_planes
      knowledge_religion profession spellcraft
    ],
    prerequisites: "Any non-good alignment, Knowledge (arcana) 8 ranks, Knowledge (religion) 8 ranks, Spell Focus (necromancy), Rebuke Undead, ability to cast 2nd-level arcane spells and 2nd-level divine spells",
    description: "Arcane-divine necromantic theurge (11/14 arcane AND 11/14 divine spellcasting progression) who stacks both caster levels for all necromancy spells, projects a Desecrate aura, and commands vast undead legions.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Dual Necromantic Progression, Rebuke Undead Stack, & Necromantic Prowess (+1 CL necromancy)", "name" => "Dual Progression & Necromantic Prowess +1" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Zone of Desecration (20-ft. Desecrate aura)", "name" => "Zone of Desecration" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Create Undead (1/day as spell-like ability)", "name" => "Create Undead (1/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Necromantic Prowess (+2 CL) & Major Desecration (altar-strength aura)", "name" => "Necromantic Prowess +2 & Major Desecration" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Create Greater Undead (1/day as spell-like ability)", "name" => "Create Greater Undead (1/day)" },
      { "level" => 11, "stat" => "specAbil", "value" => "Necromantic Prowess (+4 CL — stack full arcane + divine caster levels for necromancy)", "name" => "Necromantic Prowess +4" },
      { "level" => 14, "stat" => "specAbil", "value" => "Energy Drain (1/day as spell-like ability)", "name" => "Energy Drain (1/day)" }
    ]
  },
  {
    name: "Undead Slayer",
    key: "undead_slayer",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft gather_information heal hide jump
      knowledge_religion listen move_silently ride search sense_motive spot swim
    ],
    prerequisites: "BAB +5, Knowledge (religion) 4 ranks, Iron Will, Weapon Focus (any weapon)",
    description: "Relentless vampire- and lich-hunter with full BAB and d10 Hit Dice who bypasses undead damage reduction, deals extra strike damage against undead, and wards against energy drain and death effects.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Favored Enemy (Undead) +2 & Undead Hunting (+2 Gather Info/Listen/Search/Sense Motive/Spot)", "name" => "Favored Enemy (Undead) +2" },
      { "level" => 2, "stat" => "specAbil", "value" => "Ghost Touch Weapon (all melee/ranged weapons strike incorporeal undead normally)", "name" => "Ghost Touch Weapon" },
      { "level" => 3, "stat" => "specAbil", "value" => "Bypass Undead DR (weapons count as silver/bludgeoning/slashing/magic vs undead)", "name" => "Bypass Undead DR" },
      { "level" => 4, "stat" => "specAbil", "value" => "Death Ward (+4 saves vs energy drain, death effects, and necromancy)", "name" => "Death Ward" },
      { "level" => 5, "stat" => "specAbil", "value" => "Favored Enemy (Undead) +4 & Annihilating Strike (+2d6 damage & prevent undead from rising)", "name" => "Favored Enemy +4 & Annihilating Strike" }
    ]
  }
]

CharacterClassSeeder.seed_book("Libris Mortis", libris_mortis_classes)
