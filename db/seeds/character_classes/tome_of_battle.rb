# db/seeds/character_classes/tome_of_battle.rb
tome_of_battle_classes = [
  {
    name: "Crusader",
    key: "crusader",
    category: "Base",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      balance concentration craft diplomacy intimidate jump
      knowledge_history knowledge_religion martial_lore ride
    ],
    prerequisites: "Any non-neutral alignment (must have at least one non-neutral component)",
    description: "Devoted martial initiator of Devoted Spirit, Stone Dragon, and White Raven who channels incoming damage into Furious Counterstrike bonuses via a Delayed Damage Pool, refreshes maneuvers automatically, and protects allies with Mettle and Diehard.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Furious Counterstrike & Steely Resolve 5 (Delayed Damage Pool)", "name" => "Furious Counterstrike & Steely Resolve 5" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Indomitable Soul (+Cha to Will saves)", "name" => "Indomitable Soul" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Zealous Surge (1/day reroll failed save)", "name" => "Zealous Surge" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Steely Resolve 10", "name" => "Steely Resolve 10" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Smite (1/day, +Cha attack, +class level damage)", "name" => "Smite (1/day)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Steely Resolve 15", "name" => "Steely Resolve 15" },
      { "level" => 10, "stat" => "specAbil", "value" => "Diehard (Bonus Feat)", "name" => "Diehard" },
      { "level" => 12, "stat" => "specAbil", "value" => "Steely Resolve 20", "name" => "Steely Resolve 20" },
      { "level" => 13, "stat" => "specAbil", "value" => "Mettle", "name" => "Mettle" },
      { "level" => 16, "stat" => "specAbil", "value" => "Steely Resolve 25", "name" => "Steely Resolve 25" },
      { "level" => 18, "stat" => "specAbil", "value" => "Smite (2/day)", "name" => "Smite (2/day)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Steely Resolve 30", "name" => "Steely Resolve 30" }
    ]
  },
  {
    name: "Swordsage",
    key: "swordsage",
    category: "Base",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      balance climb concentration craft heal hide intimidate jump
      knowledge_history knowledge_local knowledge_nature knowledge_nobility
      listen martial_lore move_silently profession ride sense_motive swim tumble
    ],
    prerequisites: nil,
    description: "Mystic blade-adept of Desert Wind, Diamond Mind, Setting Sun, Shadow Hand, Stone Dragon, and Tiger Claw who gains the deepest maneuver repertoire, adds Wisdom to AC in light armor, and applies Wisdom to strike damage.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Quick to Act +1 (+1 Initiative) & Discipline Focus (Weapon Focus)", "name" => "Quick to Act +1 & Discipline Focus" },
      { "level" => 2,  "stat" => "specAbil", "value" => "AC Bonus (+Wis in light armor)", "name" => "AC Bonus (Wis)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Discipline Focus (Insightful Strike +Wis damage)", "name" => "Insightful Strike (Wis)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Quick to Act +2", "name" => "Quick to Act +2" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Sense Magic (Identify 1/day + 1/3 levels)", "name" => "Sense Magic" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Discipline Focus (Defensive Stance +2 saves)", "name" => "Defensive Stance (+2 Saves)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Evasion", "name" => "Evasion" },
      { "level" => 10, "stat" => "specAbil", "value" => "Quick to Act +3", "name" => "Quick to Act +3" },
      { "level" => 12, "stat" => "specAbil", "value" => "Discipline Focus (Insightful Strike — 2nd Discipline)", "name" => "Insightful Strike (2nd)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Quick to Act +4", "name" => "Quick to Act +4" },
      { "level" => 16, "stat" => "specAbil", "value" => "Discipline Focus (Defensive Stance — 2nd Discipline)", "name" => "Defensive Stance (2nd)" },
      { "level" => 17, "stat" => "specAbil", "value" => "Improved Evasion", "name" => "Improved Evasion" },
      { "level" => 20, "stat" => "specAbil", "value" => "Dual Boost (3/day, activate two boosts simultaneously) & Quick to Act +5", "name" => "Dual Boost & Quick to Act +5" }
    ]
  },
  {
    name: "Warblade",
    key: "warblade",
    category: "Base",
    hit_die: 12,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb concentration craft diplomacy intimidate jump
      knowledge_history knowledge_local martial_lore swim tumble
    ],
    prerequisites: nil,
    description: "Dynamic martial master of Diamond Mind, Iron Heart, Stone Dragon, Tiger Claw, and White Raven with d12 Hit Dice, full BAB, swift-action maneuver recovery, Intelligence synergy to Reflex/crits/flanking, and dual stances at 20th level.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Battle Clarity (+Int to Reflex saves) & Weapon Aptitude", "name" => "Battle Clarity & Weapon Aptitude" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Uncanny Dodge", "name" => "Uncanny Dodge" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Battle Ardor (+Int to critical confirmation rolls)", "name" => "Battle Ardor" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Bonus Feat (Warblade)", "name" => "Bonus Feat (5th)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Improved Uncanny Dodge", "name" => "Improved Uncanny Dodge" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Battle Cunning (+Int to damage vs flat-footed or flanked foes)", "name" => "Battle Cunning" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Bonus Feat (Warblade)", "name" => "Bonus Feat (9th)" },
      { "level" => 11, "stat" => "specAbil", "value" => "Battle Skill (+Int to opposed combat checks)", "name" => "Battle Skill" },
      { "level" => 13, "stat" => "specAbil", "value" => "Bonus Feat (Warblade)", "name" => "Bonus Feat (13th)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Battle Mastery (+Int to attacks of opportunity attack/damage)", "name" => "Battle Mastery" },
      { "level" => 17, "stat" => "specAbil", "value" => "Bonus Feat (Warblade)", "name" => "Bonus Feat (17th)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Stance Mastery (maintain two martial stances simultaneously)", "name" => "Stance Mastery" }
    ]
  },
  {
    name: "Bloodclaw Master",
    key: "bloodclaw_master",
    category: "Prestige",
    hit_die: 12,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb handle_animal hide intimidate jump listen
      martial_lore move_silently spot survival swim tumble
    ],
    prerequisites: "Jump 9 ranks, Multiweapon Fighting or Two-Weapon Fighting, three Tiger Claw maneuvers (including at least one stance)",
    description: "Feral Tiger Claw beast-warrior who shifts into bestial predator form with claws, eliminates off-hand Strength and two-weapon attack penalties with Tiger Claw weapons, and gains Scent and Pounce.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Shifting (1/day, +2 Str & claw attacks) & Claws of the Beast (full Str on off-hand Tiger Claw attacks)", "name" => "Shifting (1/day) & Claws of the Beast" },
      { "level" => 2, "stat" => "specAbil", "value" => "Superior Two-Weapon Fighting (0 penalty with Tiger Claw weapons) & Tiger Claw Synergy (+1/+2 damage)", "name" => "Superior Two-Weapon Fighting" },
      { "level" => 3, "stat" => "specAbil", "value" => "Shifting (2/day), Pouncing Strike, & Low-Light Vision", "name" => "Shifting (2/day) & Pouncing Strike" },
      { "level" => 4, "stat" => "specAbil", "value" => "Scent", "name" => "Scent" },
      { "level" => 5, "stat" => "specAbil", "value" => "Shifting (3/day) & Rending Claws (+2d6 rend damage)", "name" => "Shifting (3/day) & Rending Claws" }
    ]
  },
  {
    name: "Bloodstorm Blade",
    key: "bloodstorm_blade",
    category: "Prestige",
    hit_die: 12,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb craft intimidate jump martial_lore spot swim tumble
    ],
    prerequisites: "Balance 8 ranks, Point Blank Shot, Throw Anything, one Iron Heart strike and one Iron Heart stance",
    description: "Iron Heart weapon-hurler who treats thrown weapons as melee attacks (enabling Power Attack, Cleave, and Iron Heart strikes at range), bounces weapons off multiple foes, and unleashes Blade Storms.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Returning Attacks & Throw Anything (Bonus Feat)", "name" => "Returning Attacks & Throw Anything" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Martial Throw (initiate strikes with thrown weapons) & Thunderous Throw (treat ranged throws as melee attacks)", "name" => "Martial Throw & Thunderous Throw" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Bonus Fighter Feat (3rd)", "name" => "Bonus Fighter Feat (3rd)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Lightning Ricochet (weapons return immediately after each attack in full attack)", "name" => "Lightning Ricochet" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Blood Wind Ricochet", "name" => "Blood Wind Ricochet" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Bonus Fighter Feat (6th)", "name" => "Bonus Fighter Feat (6th)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Eyes of the Hawk (+4 Spot & double thrown range increment)", "name" => "Eyes of the Hawk" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Heartseeking Throw (resolve thrown attack as touch attack)", "name" => "Heartseeking Throw" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Bonus Fighter Feat (9th)", "name" => "Bonus Fighter Feat (9th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Blade Storm (make one thrown attack against every foe within range)", "name" => "Blade Storm" }
    ]
  },
  {
    name: "Deepstone Sentinel",
    key: "deepstone_sentinel",
    category: "Prestige",
    hit_die: 12,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      balance climb concentration craft intimidate jump knowledge_dungeoneering martial_lore
    ],
    prerequisites: "Dwarf, BAB +10, Balance 13 ranks, two Stone Dragon maneuvers (including one stance)",
    description: "Unshakeable dwarven geomancer of the Stone Dragon discipline who raises stone pillars beneath their feet, creates impassable stone barriers, and triggers earthquakes.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Mountain Fortress Stance (create 5-ft. stone pillar & difficult terrain aura)", "name" => "Mountain Fortress Stance" },
      { "level" => 2, "stat" => "specAbil", "value" => "Passwall (1/day) & Crashing Wave Strike (trip + extra damage)", "name" => "Passwall & Crashing Wave Strike" },
      { "level" => 3, "stat" => "specAbil", "value" => "Indomitable Redoubt (+4 saves & immovability) & Stone Curse (trap foe in stone)", "name" => "Indomitable Redoubt & Stone Curse" },
      { "level" => 4, "stat" => "specAbil", "value" => "Dragon's Tooth (erect Wall of Stone barrier)", "name" => "Dragon's Tooth" },
      { "level" => 5, "stat" => "specAbil", "value" => "Awaken the Stone Dragon (area seismic shockwave)", "name" => "Awaken the Stone Dragon" }
    ]
  },
  {
    name: "Eternal Blade",
    key: "eternal_blade",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      balance climb concentration craft diplomacy hide intimidate jump
      knowledge_history knowledge_local knowledge_nature martial_lore ride swim tumble
    ],
    prerequisites: "Elf, BAB +10, Weapon Focus (any weapon), two Devoted Spirit or Diamond Mind maneuvers",
    description: "Elven blademaster guided by an ancestral Blade Guide spirit who grants Intelligence to attack/damage, ignores damage reduction, refreshes maneuvers, and takes an immediate extra turn via Island in Time.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Blade Guide & Eternal Training (1/day, +Int attack/damage vs creature type or refresh maneuver)", "name" => "Blade Guide & Eternal Training (1/day)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Guided Strike (ignore all Damage Reduction for 1 round)", "name" => "Guided Strike" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Armored Uncanny Dodge & Eternal Training (2/day)", "name" => "Armored Uncanny Dodge & Eternal Training (2/day)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Eternal Knowledge (Blade Guide makes Knowledge checks with +class level + Int)", "name" => "Eternal Knowledge" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Eternal Training (3/day)", "name" => "Eternal Training (3/day)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Defensive Insight (+Int dodge AC vs single target)", "name" => "Defensive Insight" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Eternal Training (4/day)", "name" => "Eternal Training (4/day)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Tactical Insight (+Int attack/damage when flanking)", "name" => "Tactical Insight" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Eternal Training (5/day)", "name" => "Eternal Training (5/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Island in Time (1/encounter, take full turn immediately as an immediate action)", "name" => "Island in Time" }
    ]
  },
  {
    name: "Jade Phoenix Mage",
    key: "jade_phoenix_mage",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft intimidate jump knowledge_arcana knowledge_history
      knowledge_nobility knowledge_religion martial_lore ride spellcraft
    ],
    prerequisites: "Concentration 9 ranks, Knowledge (arcana) 2 ranks, Knowledge (history) 2 ranks, Knowledge (religion) 2 ranks, two martial maneuvers (including one stance), ability to cast 2nd-level arcane spells",
    description: "Reincarnating spellblade (8/10 arcane spellcasting AND full martial maneuver progression) with full BAB who burns spells to empower melee strikes, enters Firebird Stance, and explodes in a self-resurrecting Emerald Immolation.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Arcane Wrath (burn spell slot for +4 attack and +1d10/spell level damage) & Rite of Waking", "name" => "Arcane Wrath & Rite of Waking" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Mystic Phoenix Stance (+2 dodge AC, +1 CL, DR/evil)", "name" => "Mystic Phoenix Stance" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Empowering Strike (hit empowers next spell cast)", "name" => "Empowering Strike" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Firebird Stance (+3 CL fire spells, Fire Resistance 10, 4d6 fire aura)", "name" => "Firebird Stance" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Quickening Strike (hit quickens next spell cast)", "name" => "Quickening Strike" },
      { "level" => 10, "stat" => "specAbil", "value" => "Emerald Immolation (1/week, 20d6 fire/force explosion & reform 1d6 rounds later)", "name" => "Emerald Immolation" }
    ]
  },
  {
    name: "Master of Nine",
    key: "master_of_nine",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb concentration craft diplomacy hide intimidate jump
      knowledge_history knowledge_local knowledge_nature knowledge_nobility
      knowledge_religion martial_lore move_silently sense_motive swim tumble
    ],
    prerequisites: "Four skills at 10 ranks each, Adaptive Style, Blind-Fight, Dodge, Improved Initiative, Improved Unarmed Strike, at least one maneuver from each of six different disciplines",
    description: "Grandmaster of the Temple of Nine Swords who unlocks maneuvers across all nine martial disciplines, gains massive maneuvers readied, and maintains two stances simultaneously.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "All Nine Disciplines Access (+2 maneuvers known, +1 readied)", "name" => "All Nine Disciplines Access" },
      { "level" => 2, "stat" => "specAbil", "value" => "Dual Stance (maintain two stances for up to 10 rounds/day)", "name" => "Dual Stance" },
      { "level" => 3, "stat" => "specAbil", "value" => "Perfect Form (+1 save DC for all martial maneuvers)", "name" => "Perfect Form" },
      { "level" => 4, "stat" => "specAbil", "value" => "Counter Stance (change stance as immediate action when initiating a counter)", "name" => "Counter Stance" },
      { "level" => 5, "stat" => "specAbil", "value" => "Mastery of Nine (+2 attack/damage per discipline used in encounter)", "name" => "Mastery of Nine" }
    ]
  },
  {
    name: "Ruby Knight Vindicator",
    key: "ruby_knight_vindicator",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb concentration diplomacy hide intimidate jump
      knowledge_history knowledge_religion martial_lore sense_motive tumble
    ],
    prerequisites: "Lawful Good, Lawful Neutral, or Lawful Evil, Patron: Wee Jas, Hide 4 ranks, Intimidate 4 ranks, Knowledge (religion) 8 ranks, Turn or Rebuke Undead, one Devoted Spirit maneuver & stance, 1st-level divine spells",
    description: "Death-goddess shadow-paladin (8/10 divine spellcasting AND martial maneuver progression) with full BAB who converts Turn Undead attempts into extra swift actions via Divine Impetus.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Devoted Spirit / Shadow Hand / Stone Dragon / White Raven Access", "name" => "Vindicator Disciplines" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Divine Recovery (expend Turn Undead to recover a maneuver as swift action)", "name" => "Divine Recovery" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Armored Stealth (ignore armor check penalty on Hide)", "name" => "Armored Stealth" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Divine Fury (expend Turn Undead for +4 attack and +1d10 damage)", "name" => "Divine Fury" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Divine Impetus (expend Turn Undead for an extra swift action each round)", "name" => "Divine Impetus" },
      { "level" => 10, "stat" => "specAbil", "value" => "Ruby Knight's Boon (cast a spell and initiate a strike in the same round)", "name" => "Ruby Knight's Boon" }
    ]
  },
  {
    name: "Shadow Sun Ninja",
    key: "shadow_sun_ninja",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb concentration diplomacy escape_artist hide jump
      knowledge_religion listen martial_lore move_silently sense_motive spot swim tumble
    ],
    prerequisites: "Hide 8 ranks, Improved Unarmed Strike, one Shadow Hand maneuver and one Setting Sun maneuver (including at least one 2nd-level maneuver)",
    description: "Twilight monk-initiator who stacks levels for monk AC/unarmed damage/speed, alternates between dark negative-energy strikes and radiant positive-energy healing, and wields Void of the Shadow Sun.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Monk Abilities Stack & Touch of the Shadow Sun (negative energy touch + positive energy heal)", "name" => "Monk Stack & Touch of the Shadow Sun" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Flame of the Shadow Sun (absorb cold damage to unleash fire burst)", "name" => "Flame of the Shadow Sun" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Light Within Darkness (blinding strike from total concealment)", "name" => "Light Within Darkness" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Darkness Within Light (Shadow Jaunt teleport & stealth)", "name" => "Darkness Within Light" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Child of Shadow and Light (radiate blinding aura or incorporeal shadow form)", "name" => "Child of Shadow and Light" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Void of the Shadow Sun (absorb spell/energy to release negative-energy wave)", "name" => "Void of the Shadow Sun" },
      { "level" => 10, "stat" => "specAbil", "value" => "Balance of Light and Dark (become vampiric shadow creature for 1 min)", "name" => "Balance of Light and Dark" }
    ]
  }
]

CharacterClassSeeder.seed_book("Tome of Battle", tome_of_battle_classes)
