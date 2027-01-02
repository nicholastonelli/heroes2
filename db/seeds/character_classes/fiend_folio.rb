# db/seeds/character_classes/fiend_folio.rb
fiend_folio_classes = [
  {
    name: "Faith Scion",
    key: "faith_scion",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft diplomacy heal intimidate jump
      knowledge_planes knowledge_religion ride sense_motive
    ],
    prerequisites: "Any good or evil alignment (extreme corner alignment matching patron), BAB +6, Knowledge (religion) 4 ranks, Iron Will, Power Attack",
    description: "Planar zealot with full BAB and d10 Hit Dice who channels divine convictions into Smite Opposition, sacred/profane weapon enhancements, and planar resistances.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Detect Opposition (at will) & Smite Opposition (1/day, +Cha attack, +class level damage)", "name" => "Detect & Smite Opposition (1/day)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Aura of Conviction (+2 morale saves vs fear/compulsion to allies)", "name" => "Aura of Conviction" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Aligned Weapon (held weapons count as good/evil/lawful/chaotic-aligned)", "name" => "Aligned Weapon" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Smite Opposition (2/day) & Energy Resistance 10", "name" => "Smite Opposition (2/day) & Energy Resistance 10" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Planar Ward (+4 saves vs spells/SLAs of opposed alignment)", "name" => "Planar Ward" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Smite Opposition (3/day)", "name" => "Smite Opposition (3/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Avatar of Faith (Outsider type, DR 10/opposed alignment)", "name" => "Avatar of Faith" }
    ]
  },
  {
    name: "Fiend of Blasphemy",
    key: "fiend_of_blasphemy",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      bluff concentration craft diplomacy disguise gather_information
      intimidate knowledge_arcana knowledge_planes knowledge_religion
      sense_motive spellcraft
    ],
    prerequisites: "Any evil alignment, Outsider type (evil subtype), Knowledge (religion) 8 ranks, Spellcraft 6 ranks, ability to cast 2nd-level spells or SLAs",
    description: "Unholy fiendish cult-founder (4/6 divine spellcasting) who forms blood-pacts with mortal cultists to grant them clerical spells and rebuke undead, drains sacrificial victims, and blasphemes against good.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Blood Oath (sponsor mortal cultists with divine spellcasting) & Undetectable Alignment", "name" => "Blood Oath & Undetectable Alignment" },
      { "level" => 2, "stat" => "specAbil", "value" => "Transfer Spell-Like Ability (lend SLA to bonded cultist)", "name" => "Transfer Spell-Like Ability" },
      { "level" => 3, "stat" => "specAbil", "value" => "Unholy Grace (+Cha deflection AC & +Cha saves vs good spells)", "name" => "Unholy Grace" },
      { "level" => 4, "stat" => "specAbil", "value" => "Locate Cultist (Discern Location at will on bonded followers)", "name" => "Locate Cultist" },
      { "level" => 5, "stat" => "specAbil", "value" => "Mind Control (Telepathy & Dominate Person at will on bonded cultists)", "name" => "Mind Control" },
      { "level" => 6, "stat" => "specAbil", "value" => "Blasphemy (1/day as spell-like ability)", "name" => "Blasphemy (1/day)" }
    ]
  },
  {
    name: "Fiend of Corruption",
    key: "fiend_of_corruption",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise bluff concentration craft diplomacy disguise forgery
      gather_information hide intimidate knowledge_arcana knowledge_local
      knowledge_nobility knowledge_planes listen move_silently sense_motive
      sleight_of_hand spot
    ],
    prerequisites: "Any evil alignment, Outsider type (evil subtype), Bluff 8 ranks, Diplomacy 8 ranks, Sense Motive 6 ranks",
    description: "Insidious tempter of mortal souls who assumes innocent humanoid guises, grants dark wishes and faustian pacts to corrupt targets, and harvests damned souls.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Alternate Form (humanoid guise) & Read Thoughts (Detect Thoughts at will)", "name" => "Alternate Form & Read Thoughts" },
      { "level" => 2, "stat" => "specAbil", "value" => "Suggestion (at will) & Whispered Temptation (+4 Bluff/Diplomacy)", "name" => "Suggestion & Whispered Temptation" },
      { "level" => 3, "stat" => "specAbil", "value" => "Fiendish Favor (grant temporary +4 ability score or feat to mortal mark)", "name" => "Fiendish Favor" },
      { "level" => 4, "stat" => "specAbil", "value" => "Mark of Justice / Geas (bind mortal to corrupting quest)", "name" => "Corrupting Geas" },
      { "level" => 5, "stat" => "specAbil", "value" => "Major Creation / Fabricate (conjure tempting wealth & gifts)", "name" => "Tempting Wealth" },
      { "level" => 6, "stat" => "specAbil", "value" => "Soul Bargain (1/day, Limited Wish / Wish in exchange for mortal soul)", "name" => "Soul Bargain" }
    ]
  },
  {
    name: "Fiend of Possession",
    key: "fiend_of_possession",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      bluff concentration disguise hide intimidate knowledge_arcana
      knowledge_planes listen move_silently sense_motive spot
    ],
    prerequisites: "Any evil alignment, Outsider type (evil subtype), Hide 8 ranks, Knowledge (the planes) 5 ranks, Will save +5",
    description: "Incorporeal spirit-possessor that vanishes into ethereal form, inhabits inanimate objects or living mortals, animates and curses weapons, and hijacks victims' bodies from within.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Ethereal Form (become ethereal at will) & Possess Object", "name" => "Ethereal Form & Possess Object" },
      { "level" => 2, "stat" => "specAbil", "value" => "Curse Object (inflict cursed properties on possessed gear) & Magic Item (grant +1/+2/+3/+4 enhancement to possessed weapon/armor)", "name" => "Curse & Enhance Possessed Item" },
      { "level" => 3, "stat" => "specAbil", "value" => "Animate Object (animate possessed object as construct)", "name" => "Animate Object" },
      { "level" => 4, "stat" => "specAbil", "value" => "Possess Creature (enter living host's body) & Ally or Enemy (buff or penalize host)", "name" => "Possess Creature" },
      { "level" => 5, "stat" => "specAbil", "value" => "Control Creature (full domination of possessed host's body and actions)", "name" => "Control Creature" },
      { "level" => 6, "stat" => "specAbil", "value" => "Possess Noncontinuous Object (inhabit structures, walls, or dungeons)", "name" => "Possess Noncontinuous Object" }
    ]
  }
]

CharacterClassSeeder.seed_book("Fiend Folio", fiend_folio_classes)
