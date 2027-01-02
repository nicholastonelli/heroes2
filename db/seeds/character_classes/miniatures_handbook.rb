# db/seeds/character_classes/miniatures_handbook.rb
miniatures_handbook_classes = [
  {
    name: "Healer",
    key: "healer",
    category: "Base",
    hit_die: 8,
    bab_progression: "half",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft diplomacy handle_animal heal
      knowledge_nature knowledge_religion profession sense_motive spellcraft survival
    ],
    prerequisites: "Any good alignment",
    description: "Dedicated divine restorative caster (Wis/Cha-based, 1st–9th level) who adds Charisma to all healing spells (Healing Hands), removes paralysis/disease/fear/poison/blindness at will, calls a Celestial Unicorn companion, and casts True Resurrection once per week.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Healing Hands (+Cha to all healing spells) & Skill Focus (Heal)", "name" => "Healing Hands & Skill Focus (Heal)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Cleanse Paralysis (1/day + Cha)", "name" => "Cleanse Paralysis" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Cleanse Disease (1/day + Cha)", "name" => "Cleanse Disease" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Cleanse Fear (1/day + Cha)", "name" => "Cleanse Fear" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Cleanse Poison (1/day + Cha)", "name" => "Cleanse Poison" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Cleanse Blindness (1/day + Cha)", "name" => "Cleanse Blindness" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Cleanse Spirit (1/day + Cha, Restoration)", "name" => "Cleanse Spirit" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Celestial Companion (Unicorn / Androsphinx / Couatl / Lammasu)", "name" => "Celestial Companion" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Cleanse Petrification (1/day + Cha)", "name" => "Cleanse Petrification" },
      { "level" => 10, "stat" => "specAbil", "value" => "Effortless Healing (Cast healing spells without provoking AoOs)", "name" => "Effortless Healing" },
      { "level" => 15, "stat" => "specAbil", "value" => "New Limb (1/day, Regenerate)", "name" => "New Limb" },
      { "level" => 20, "stat" => "specAbil", "value" => "New Life (1/week, True Resurrection)", "name" => "New Life" }
    ]
  },
  {
    name: "Marshal",
    key: "marshal",
    category: "Base",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      bluff diplomacy handle_animal intimidate knowledge_all
      listen perform ride sense_motive spot swim
    ],
    prerequisites: nil,
    description: "Battlefield commander proficient with all weapons, armor, and shields who projects simultaneous Minor Auras (adding Charisma to allies' checks/damage/initiative) and Major Auras (+1 to +4 to AC, attacks, saves, or damage) and grants bonus move actions.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Minor Aura (+Cha to chosen ally checks/rolls) & Skill Focus (Diplomacy)", "name" => "Minor Aura (1st) & Skill Focus (Diplomacy)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Major Aura +1 (+1 bonus to allies within 60 ft.)", "name" => "Major Aura +1" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Minor Aura (2nd)", "name" => "Minor Aura (2nd)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Grant Move Action (1/day, allies within 30 ft. take immediate move action)", "name" => "Grant Move Action (1/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Minor Aura (3rd)", "name" => "Minor Aura (3rd)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Major Aura +2 & Minor Aura (4th)", "name" => "Major Aura +2 & Minor Aura (4th)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Grant Move Action (2/day)", "name" => "Grant Move Action (2/day)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Minor Aura (5th)", "name" => "Minor Aura (5th)" },
      { "level" => 12, "stat" => "specAbil", "value" => "Grant Move Action (3/day) & Minor Aura (6th)", "name" => "Grant Move Action (3/day) & Minor Aura (6th)" },
      { "level" => 14, "stat" => "specAbil", "value" => "Major Aura +3", "name" => "Major Aura +3" },
      { "level" => 15, "stat" => "specAbil", "value" => "Minor Aura (7th)", "name" => "Minor Aura (7th)" },
      { "level" => 16, "stat" => "specAbil", "value" => "Grant Move Action (4/day)", "name" => "Grant Move Action (4/day)" },
      { "level" => 19, "stat" => "specAbil", "value" => "Minor Aura (8th)", "name" => "Minor Aura (8th)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Major Aura +4 & Grant Move Action (5/day)", "name" => "Major Aura +4 & Grant Move Action (5/day)" }
    ]
  },
  {
    name: "Bonded Summoner",
    key: "bonded_summoner",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft knowledge_arcana knowledge_planes profession speak_language spellcraft
    ],
    prerequisites: "Knowledge (the planes) 8 ranks, Speak Auran/Aquan/Ignan/Terran, Summon Familiar class feature, ability to cast 2nd-level arcane spells",
    description: "Elemental binder (5/10 arcane spellcasting) who transforms their familiar into an Elder Elemental companion, gains energy immunity, and becomes a true Elemental at 10th level.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Elemental Companion (Small Elemental) & Resistance to Energy 10", "name" => "Elemental Companion (Small) & Resistance 10" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Elemental Companion (Medium Elemental)", "name" => "Elemental Companion (Medium)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Elemental Companion (Large Elemental) & Resistance to Energy 20", "name" => "Elemental Companion (Large) & Resistance 20" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Elemental Companion (Huge Elemental)", "name" => "Elemental Companion (Huge)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Elemental Companion (Greater Elemental) & Immunity to Energy", "name" => "Elemental Companion (Greater) & Immunity" },
      { "level" => 10, "stat" => "specAbil", "value" => "Elemental Type (Elemental traits, Darkvision 60 ft.) & Elder Elemental Companion", "name" => "Elemental Type & Elder Companion" }
    ]
  },
  {
    name: "Dragon Samurai",
    key: "dragon_samurai",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft diplomacy intimidate jump knowledge_arcana ride swim
    ],
    prerequisites: "Alignment matching patron dragon, BAB +5, Knowledge (arcana) 2 ranks, Speak Draconic",
    description: "Draconic knight with full BAB who channels elemental energy through melee weapons, gains energy resistance and immunity, breathes elemental fire/cold/acid/lightning, and gains Frightful Presence.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Elemental Weapon (+1d6 energy damage) & Resistance to Energy 5", "name" => "Elemental Weapon (+1d6) & Resistance 5" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Breath Weapon (1/day, 2d8)", "name" => "Breath Weapon (2d8)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Resistance to Energy 10", "name" => "Resistance to Energy 10" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Breath Weapon (4d8) & Frightful Presence", "name" => "Breath Weapon (4d8) & Frightful Presence" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Blind-Fight (Bonus Feat) & Resistance to Energy 15", "name" => "Blind-Fight & Resistance 15" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Breath Weapon (6d8)", "name" => "Breath Weapon (6d8)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Resistance to Energy 20", "name" => "Resistance to Energy 20" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Breath Weapon (8d8) & Greater Elemental Weapon (+2d6 energy damage)", "name" => "Breath Weapon (8d8) & Greater Elemental Weapon" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Immunity to Energy (patron dragon element)", "name" => "Immunity to Energy" },
      { "level" => 10, "stat" => "specAbil", "value" => "Breath Weapon (10d8)", "name" => "Breath Weapon (10d8)" }
    ]
  },
  {
    name: "Havoc Mage",
    key: "havoc_mage",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft intimidate jump knowledge_arcana ride spellcraft swim
    ],
    prerequisites: "BAB +5, Knowledge (arcana) 5 ranks, proficiency with all martial weapons, ability to cast 2nd-level arcane spells",
    description: "Frontline battle-caster (3/5 arcane spellcasting) who casts spells simultaneously while executing melee weapon attacks via Battlecast without provoking attacks of opportunity.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Battlecast (cast 2nd-level or lower spell + make melee attack as full-round action)", "name" => "Battlecast (2nd Level)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Battlecast (cast 4th-level or lower spell + melee attack)", "name" => "Battlecast (4th Level)" },
      { "level" => 5, "stat" => "specAbil", "value" => "Battlecast (cast 8th-level or lower spell + melee attack)", "name" => "Battlecast (8th Level)" }
    ]
  },
  {
    name: "Tactical Soldier",
    key: "tactical_soldier",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb craft handle_animal intimidate jump ride swim
    ],
    prerequisites: "BAB +5, Cleave, Combat Reflexes, Power Attack",
    description: "Phalanx formation specialist with full BAB who grants allies extra flanking bonuses, intercepts attacks meant for adjacent comrades, and triggers cascading cleave attacks.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Flanker (+4 flanking attack bonus for you and allies)", "name" => "Flanker (+4)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Sidestep (5-ft. step after making an AoO)", "name" => "Sidestep" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Interpose (redirect adjacent ally's hit onto yourself)", "name" => "Interpose" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Defensive Strike (+4 attack vs foe who misses you)", "name" => "Defensive Strike" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Offensive Strike (-2 AC for +4 attack/damage)", "name" => "Offensive Strike" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Delay Death (1/day, continue fighting below -9 HP for 1 round)", "name" => "Delay Death" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Unbalancing Blow (force Reflex save or prone on heavy hit)", "name" => "Unbalancing Blow" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Reciprocal Strike (make AoO against foe who damages adjacent ally)", "name" => "Reciprocal Strike" },
      { "level" => 10, "stat" => "specAbil", "value" => "Advantageous Avoidance (ignore all AoOs from movement)", "name" => "Advantageous Avoidance" }
    ]
  },
  {
    name: "Warchief",
    key: "warchief",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb craft handle_animal intimidate jump ride swim
    ],
    prerequisites: "BAB +3, Leadership, must be a tribal leader or commander of a warband",
    description: "Fierce tribal warlord who drives followers into a berserk Tribal Frenzy (+2 to +10 Strength for all allies at the cost of 1 HP/round), gains huge Leadership bonuses, and rallies devoted bodyguards.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Tribal Frenzy (+2 Str to all allies within 30 ft.)", "name" => "Tribal Frenzy (+2 Str)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Warchief's Leadership (+2 Leadership score)", "name" => "Warchief's Leadership +2" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Tribal Frenzy (+4 Str to allies)", "name" => "Tribal Frenzy (+4 Str)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Devoted Bodyguards (followers intercept attacks aimed at you)", "name" => "Devoted Bodyguards" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Tribal Frenzy (+6 Str to allies)", "name" => "Tribal Frenzy (+6 Str)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Warchief's Leadership (+4 Leadership score)", "name" => "Warchief's Leadership +4" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Tribal Frenzy (+8 Str to allies)", "name" => "Tribal Frenzy (+8 Str)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Rally (1/day, cure fear/stun/daze and grant temp HP to tribe)", "name" => "Rally" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Tribal Frenzy (+10 Str to allies)", "name" => "Tribal Frenzy (+10 Str)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Warchief's Leadership (+6) & Die for the Warchief", "name" => "Warchief's Leadership +6 & Die for the Warchief" }
    ]
  }
]

CharacterClassSeeder.seed_book("Miniatures Handbook", miniatures_handbook_classes)
