# db/seeds/character_classes/players_guide_to_faerun.rb
players_guide_to_faerun_classes = [
  {
    name: "Arcane Devotee",
    key: "arcane_devotee",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft knowledge_arcana knowledge_religion
      profession sense_motive spellcraft
    ],
    prerequisites: "Knowledge (arcana) 8 ranks, Knowledge (religion) 8 ranks, any metamagic feat, ability to cast 4th-level arcane spells, patron deity",
    description: "Pious wizard-theologian (5/5 arcane spellcasting) who channels divine faith to enlarge spells for free, shield allies from offensive magic, and summon sacred divine guardians.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Enlarge Spell (Bonus Feat) & Sacred Defense (+1/+2/+3 saves vs divine spells and outsiders)", "name" => "Enlarge Spell & Sacred Defense +1" },
      { "level" => 2, "stat" => "specAbil", "value" => "Alignment Focus (+1 CL on spells matching deity's alignment)", "name" => "Alignment Focus" },
      { "level" => 3, "stat" => "specAbil", "value" => "Sacred Defense (+2 saves) & Divine Shroud (grant allies Spell Resistance 12 + level)", "name" => "Sacred Defense +2 & Divine Shroud" },
      { "level" => 4, "stat" => "specAbil", "value" => "Mighty Contagion / Sacred Guardian (Summon Monster VI/VII aligned outsider 1/day)", "name" => "Sacred Guardian" },
      { "level" => 5, "stat" => "specAbil", "value" => "Sacred Defense (+3 saves) & Divine Conduit (cast domain spells via arcane slots)", "name" => "Sacred Defense +3 & Divine Conduit" }
    ]
  },
  {
    name: "Divine Champion",
    key: "divine_champion",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb craft handle_animal intimidate jump knowledge_religion ride swim
    ],
    prerequisites: "BAB +7, Knowledge (religion) 3 ranks, Weapon Focus (deity's favored weapon), patron deity",
    description: "Holy temple warrior with full BAB and d10 Hit Dice who gains Lay on Hands, Sacred Defense, Smite Infidel, bonus combat feats, and Divine Wrath.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Lay on Hands & Sacred Defense (+1/+2 saves vs divine spells and outsiders)", "name" => "Lay on Hands & Sacred Defense +1" },
      { "level" => 2, "stat" => "specAbil", "value" => "Bonus Fighter Feat (2nd)", "name" => "Bonus Fighter Feat (2nd)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Smite Infidel (1/day, +Cha attack, +class level damage vs other-faith foes) & Sacred Defense (+2)", "name" => "Smite Infidel & Sacred Defense +2" },
      { "level" => 4, "stat" => "specAbil", "value" => "Bonus Fighter Feat (4th)", "name" => "Bonus Fighter Feat (4th)" },
      { "level" => 5, "stat" => "specAbil", "value" => "Divine Wrath (1/day — +3 attack/damage/saves & DR 5/- for Cha rounds)", "name" => "Divine Wrath" }
    ]
  },
  {
    name: "Divine Disciple",
    key: "divine_disciple",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy knowledge_religion profession sense_motive spellcraft
    ],
    prerequisites: "Diplomacy 5 ranks, Knowledge (religion) 8 ranks, ability to cast 4th-level divine spells, patron deity",
    description: "Chosen emissary of a Faerûnian deity (5/5 divine spellcasting) who unlocks an extra Deity Domain, communicates telepathically with fellow worshippers, and ascends into a native Outsider.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Divine Emissary (telepathy 60 ft. with outsiders and co-religionists) & New Domain (1st)", "name" => "Divine Emissary & New Domain" },
      { "level" => 2, "stat" => "specAbil", "value" => "Sacred Defense (+1/+2 saves vs divine spells and outsiders)", "name" => "Sacred Defense +1" },
      { "level" => 3, "stat" => "specAbil", "value" => "Imbue with Spell Ability (at will on faithful allies)", "name" => "Imbue with Spell Ability" },
      { "level" => 4, "stat" => "specAbil", "value" => "Sacred Defense (+2 saves) & Greater Domain Power", "name" => "Sacred Defense +2" },
      { "level" => 5, "stat" => "specAbil", "value" => "Transcendence (Outsider type, native, DR 10/magic, Darkvision 60 ft.)", "name" => "Transcendence (Outsider Type)" }
    ]
  },
  {
    name: "Divine Seeker",
    key: "divine_seeker",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb decipher_script disable_device disguise
      escape_artist gather_information hide jump knowledge_local
      knowledge_religion listen move_silently open_lock search sense_motive
      sleight_of_hand spot swim tumble use_magic_device use_rope
    ],
    prerequisites: "Disable Device 8 ranks, Hide 10 ranks, Knowledge (religion) 3 ranks, Move Silently 8 ranks, Open Lock 8 ranks, Search 8 ranks, patron deity",
    description: "Temple relic-hunter and sacred thief who combines Sneak Attack, Trapfinding, and Evasion with Sacred Stealth, Sanctuary, and Thwart Divination.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Sacred Stealth (+2 Hide/Move Silently), Sacred Defense (+1), & Trapfinding", "name" => "Sacred Stealth & Trapfinding" },
      { "level" => 2, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6 & Locate Object (1/day)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Obscure Object (1/day) & Sacred Defense (+2)", "name" => "Obscure Object & Sacred Defense +2" },
      { "level" => 4, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6 & Divine Perseverance (stabilize & heal below 0 HP 1/day)" },
      { "level" => 5, "stat" => "specAbil", "value" => "Thwart Divination (Nondetection & Mind Blank vs scrying)", "name" => "Thwart Divination" }
    ]
  },
  {
    name: "Evereskan Tomb Guardian",
    key: "evereskan_tomb_guardian",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb hide jump knowledge_history knowledge_religion
      listen move_silently search sense_motive spot survival tumble
    ],
    prerequisites: "Elf or Half-Elf, BAB +5, Hide 4 ranks, Knowledge (history) 2 ranks, Move Silently 4 ranks, Alertness, Dodge, Mobility, Weapon Finesse",
    description: "Elven crypt-defender of Evereska with full BAB who strikes tomb-robbers with Sneak Attack, gains Nimble Defense, senses undead, and slips through stone walls.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Tomb Sense (+2 Listen/Search/Spot/Survival in ruins) & Nimble Defense (+1 dodge AC)", "name" => "Tomb Sense & Nimble Defense" },
      { "level" => 2, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6 & Spring Attack (Bonus Feat)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Death Ward (+4 saves vs undead/necromancy) & Turn Undead (1/day)", "name" => "Death Ward & Turn Undead" },
      { "level" => 4, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6 & Pass Without Trace" },
      { "level" => 5, "stat" => "specAbil", "value" => "Tomb Step (Dimension Door within elven ruins) & Hide in Plain Sight", "name" => "Tomb Step & Hide in Plain Sight" }
    ]
  },
  {
    name: "Eye of Horus-Re",
    key: "eye_of_horus_re",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal knowledge_arcana knowledge_religion
      listen profession sense_motive spellcraft spot
    ],
    prerequisites: "Lawful Good or Neutral Good, Patron: Horus-Re, Knowledge (religion) 8 ranks, Extra Turning, Sun domain, ability to cast Searing Light",
    description: "Mulhorandi solar-priest (10/10 divine spellcasting) who channels the blazing Eye of Horus-Re to fire searing solar beams, gain True Seeing, and obliterate undead.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Positive Energy Burst (expend 2 turns for 1d6/level AoE) & Turn Undead Stack", "name" => "Positive Energy Burst & Turn Stack" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Fearless (immunity to fear) & Solar Sight (Darkvision 60 ft. & immune to blindness)", "name" => "Fearless & Solar Sight" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Eye of Horus-Re (1/day — Searing Light / Sunbeam gaze ray)", "name" => "Eye of Horus-Re (1/day)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "True Seeing (1/day)", "name" => "True Seeing (1/day)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Eye of Horus-Re (2/day) & Blinding Radiance (Daylight aura)", "name" => "Eye of Horus-Re (2/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Sunburst (1/day) & Greater Turning (at will vs undead)", "name" => "Sunburst & Greater Turning" }
    ]
  },
  {
    name: "Hammer of Moradin",
    key: "hammer_of_moradin",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft diplomacy intimidate jump
      knowledge_architecture knowledge_dungeoneering knowledge_religion sense_motive
    ],
    prerequisites: "Dwarf, Lawful Good, Patron: Moradin, BAB +7, Craft (armorsmithing or weaponsmithing) 10 ranks, Knowledge (religion) 5 ranks, Iron Will, Weapon Focus (warhammer), ability to cast 2nd-level divine spells",
    description: "Dwarven warhammer-champion with full BAB and d10 Hit Dice who hurls returning thunder-hammers, adds twice Strength to warhammer damage (Power Strike), and shatters giants/goblins/drow.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Aura of Courage & Hammer Throw (warhammer gains Throwing property)", "name" => "Aura of Courage & Hammer Throw" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Damage Reduction 1/- & Goblin/Giant Killer (+2d6 damage vs goblins/orcs/giants/drow)", "name" => "DR 1/- & Goblin/Giant Killer" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Hammer Return (thrown warhammer returns immediately) & Far Shot (Bonus Feat)", "name" => "Hammer Return & Far Shot" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Quake (1/day — Earthquake shockwave slam) & Damage Reduction 2/-", "name" => "Quake & DR 2/-" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Power Strike (add 2x Strength modifier to warhammer damage)", "name" => "Power Strike (2x Str)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Damage Reduction 3/- & Thunder Strike (daze/deafen foes on hit)", "name" => "DR 3/- & Thunder Strike" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Damage Reduction 4/- & Stalwart (Mettle)", "name" => "DR 4/- & Stalwart (Mettle)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Bones of the Earth (Stoneskin / Earth Glide 1/day) & Damage Reduction 5/-", "name" => "Bones of the Earth & DR 5/-" }
    ]
  },
  {
    name: "Harper Agent",
    key: "harper_agent",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb craft diplomacy disguise escape_artist
      gather_information hide jump knowledge_arcana knowledge_geography
      knowledge_history knowledge_local knowledge_nature knowledge_nobility
      knowledge_religion listen move_silently perform profession search
      sense_motive sleight_of_hand speak_language spot survival swim tumble use_magic_device
    ],
    prerequisites: "Any non-evil alignment, Diplomacy 8 ranks, Knowledge (local) 4 ranks, Perform (any) 4 ranks, Sense Motive 4 ranks, Survival 2 ranks, Alertness, Iron Will",
    description: "Secretive bard-ranger operative of Those Who Harp (4/5 arcane or divine spellcasting) who unlocks Harper Knowledge, crafts magical instruments, wards against mind-control, and resists Zhentarim/Red Wizard magic.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Harper Knowledge (Bardic Knowledge) & Favored Enemy (+2 vs Zhentarim/Red Wizards/Cult of the Dragon)", "name" => "Harper Knowledge & Favored Enemy" },
      { "level" => 2, "stat" => "specAbil", "value" => "Deneir's Eye (+2 saves vs glyphs/symbols/illusions) & Lliira's Heart (+2 saves vs compulsion/fear)", "name" => "Deneir's Eye & Lliira's Heart" },
      { "level" => 3, "stat" => "specAbil", "value" => "Tymora's Smile (1/day — +2 luck bonus on a single saving throw)", "name" => "Tymora's Smile" },
      { "level" => 4, "stat" => "specAbil", "value" => "Craft Harper Item (create Harper pins & musical instruments)", "name" => "Craft Harper Item" },
      { "level" => 5, "stat" => "specAbil", "value" => "Lurue's Voice (Speak with Animals/Plants at will) & Master Harper (+2 Bardic Music/spell DCs)", "name" => "Lurue's Voice & Master Harper" }
    ]
  },
  {
    name: "Hathran",
    key: "hathran",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy handle_animal intimidate knowledge_arcana
      knowledge_geography knowledge_local knowledge_nature knowledge_religion
      perform profession sense_motive spellcraft survival
    ],
    prerequisites: "Female, Any lawful or neutral good/neutral alignment, Knowledge (nature) 4 ranks, Knowledge (religion) 4 ranks, Ethran, Leadership, ability to cast 4th-level arcane or divine spells, Rashemen region",
    description: "Wychlaran witch-queen of Rashemen (10/10 arcane or divine spellcasting) who leads Circle Magic rituals to boost caster levels up to 40th, commands Rashemi spirits, and casts spontaneously from their entire class list.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Circle Leader (lead Circle Magic rituals) & Rashemi Spirit Magic (spontaneously cast any spell on class list in Rashemen)", "name" => "Circle Leader & Rashemi Spirit Magic" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Spirit Concordat (1/day — summon/command telthor nature spirits)", "name" => "Spirit Concordat" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Place Magic (cast spells anywhere as if inside Rashemen)", "name" => "Place Magic" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Great Circle Leader (lead up to 9 circle participants)", "name" => "Great Circle Leader" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Fearsome Mask (+4 Intimidate & Cause Fear / Fear gaze)", "name" => "Fearsome Mask" },
      { "level" => 10, "stat" => "specAbil", "value" => "High Wychlaran (permanent Ethereal/Spirit affinity & +2 CL)", "name" => "High Wychlaran" }
    ]
  },
  {
    name: "Incantatrix",
    key: "incantatrix",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft knowledge_arcana knowledge_planes profession spellcraft
    ],
    prerequisites: "Concentration 4 ranks, Knowledge (arcana) 8 ranks, Spellcraft 8 ranks, Iron Will, any metamagic feat, ability to cast 3rd-level arcane spells (must not have Abjuration as prohibited school)",
    description: "Supreme metamagic specialist (10/10 arcane spellcasting) who sacrifices one prohibited school to apply metamagic to active spells via Spellcraft checks, steals spells, and reduces metamagic level costs.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Focused Studies (prohibit 1 school) & Bonus Metamagic Feat (1st)", "name" => "Focused Studies & Bonus Metamagic Feat" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Cooperative Metamagic (apply metamagic to ally's spell as ready action)", "name" => "Cooperative Metamagic" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Metamagic Effect (apply metamagic to active spell/item via Spellcraft check)", "name" => "Metamagic Effect" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Bonus Metamagic Feat (4th)", "name" => "Bonus Metamagic Feat (4th)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Metamagic Spell Trigger (apply metamagic to wands/staffs)", "name" => "Metamagic Spell Trigger" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Seize Concentration (take control of another caster's concentration spell)", "name" => "Seize Concentration" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Bonus Metamagic Feat (7th) & Instant Metamagic (1/day, apply metamagic without raising slot)", "name" => "Bonus Feat & Instant Metamagic (1/day)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Snatch Spell (hijack ongoing spell effect from original caster)", "name" => "Snatch Spell" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Instant Metamagic (2/day)", "name" => "Instant Metamagic (2/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Improved Metamagic (reduce slot cost of all metamagic feats by 1, min +1) & Bonus Metamagic Feat", "name" => "Improved Metamagic & Bonus Feat" }
    ]
  },
  {
    name: "Martyred Champion of Ilmater",
    key: "martyred_champion_of_ilmater",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal knowledge_religion profession sense_motive
    ],
    prerequisites: "Lawful Good, Patron: Ilmater, BAB +7, Diplomacy 5 ranks, Knowledge (religion) 3 ranks, Diehard, Endurance, Great Fortitude, Lay on Hands class feature",
    description: "Self-sacrificing paladin-saint of the Crying God (3/5 divine spellcasting) with full BAB and d10 Hit Dice who absorbs allies' wounds, gains Damage Reduction, and channels Ilmater's Endurance.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Divine Grace Stack, Lay on Hands Stack, & Pain Bearer (absorb damage/afflictions from touched ally)", "name" => "Pain Bearer & Lay on Hands Stack" },
      { "level" => 2, "stat" => "specAbil", "value" => "Damage Reduction 2/- & Glory of the Martyr (Shield Other aura on all allies)", "name" => "DR 2/- & Glory of the Martyr" },
      { "level" => 3, "stat" => "specAbil", "value" => "Martyr's Endurance (continue fighting without penalty down to -9 HP)", "name" => "Martyr's Endurance" },
      { "level" => 4, "stat" => "specAbil", "value" => "Damage Reduction 4/- & Smite Evil (1/day)", "name" => "DR 4/- & Smite Evil" },
      { "level" => 5, "stat" => "specAbil", "value" => "Avatar of Ilmater (DR 6/- & immunity to pain, stunning, and nonlethal damage)", "name" => "Avatar of Ilmater" }
    ]
  },
  {
    name: "Morninglord of Lathander",
    key: "morninglord_of_lathander",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal knowledge_arcana knowledge_religion
      perform profession sense_motive spellcraft
    ],
    prerequisites: "Neutral Good, Patron: Lathander, Knowledge (religion) 8 ranks, Extra Turning, ability to cast Daylight (or Sun domain)",
    description: "Dawn-bringing high priest of Lathander (10/10 divine spellcasting) who channels Greater Turning daily, infuses light spells with maximized solar power, and banishes undead with Aura of Radiance.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Bane of the Restless (Greater Turning 1/day + extra uses) & Turn Undead Stack", "name" => "Bane of the Restless & Turn Stack" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Creative Fire (+2 Craft & Daylight at will)", "name" => "Creative Fire & Daylight" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Aura of Radiance (30-ft. sunlight aura damaging undead & dispelling darkness)", "name" => "Aura of Radiance" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Blessing of the Dawn (Maximize all [Light] spells automatically)", "name" => "Blessing of the Dawn" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Rejuvenation of the Morn (Mass Cure Light Wounds / Restoration 1/day)", "name" => "Rejuvenation of the Morn" },
      { "level" => 10, "stat" => "specAbil", "value" => "Maximize Turning (maximize all Turn Undead damage rolls)", "name" => "Maximize Turning" }
    ]
  },
  {
    name: "Shaaryan Hunter",
    key: "shaaryan_hunter",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      climb craft handle_animal heal hide jump knowledge_geography
      knowledge_nature listen move_silently ride search spot survival swim use_rope
    ],
    prerequisites: "BAB +5, Handle Animal 5 ranks, Ride 8 ranks, Survival 5 ranks, Mounted Archery, Mounted Combat, Track, Shaar region",
    description: "Plains-riding nomad archer (5/10 ranger spellcasting) with full BAB who fires bows at full gallop with zero penalty, bonds a swift Shaaryan warhorse, and tracks across open grasslands.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Mounted Mastery (no penalty firing ranged weapons on double-moving mount) & Share Mount", "name" => "Mounted Mastery & Share Mount" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Mounted Speed (+10 ft. mount speed) & Swift Tracker", "name" => "Mounted Speed (+10 ft.) & Swift Tracker" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Burst of Speed (double mount speed for 1 minute 1/day) & Favored Enemy (+2)", "name" => "Burst of Speed & Favored Enemy" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Superior Mounted Archery (no penalty even when mount is running)", "name" => "Superior Mounted Archery" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Mounted Evasion (grant Evasion to both rider and mount)", "name" => "Mounted Evasion" },
      { "level" => 10, "stat" => "specAbil", "value" => "Hawkeye Volley (full ranged attack at any point during mount's full run)", "name" => "Hawkeye Volley" }
    ]
  },
  {
    name: "Shadow Adept",
    key: "shadow_adept",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft disguise hide knowledge_arcana
      knowledge_planes profession spellcraft
    ],
    prerequisites: "Any non-good alignment, Knowledge (arcana) 8 ranks, Spellcraft 8 ranks, Shadow Weave Magic, any metamagic feat, ability to cast 3rd-level arcane or divine spells",
    description: "Master of Shar's Shadow Weave (10/10 arcane or divine spellcasting) who unlocks Insidious, Pernicious, and Tenacious Magic for free, gains Shadow Double mirror images, and sees in magical darkness.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Shadow Defense (+1/+2/+3 saves vs Weave spells) & Bonus Shadow Weave Feats (Insidious, Pernicious, Tenacious Magic)", "name" => "Shadow Defense & Shadow Weave Feats" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Low-Light Vision & Darkvision 60 ft.", "name" => "Low-Light Vision & Darkvision" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Spell Power (+1/+2/+3 CL/DC on enchantment/illusion/necromancy/darkness spells)", "name" => "Spell Power +1" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Shadow Double (1/day — Simulacrum / shadow duplicate decoy)", "name" => "Shadow Double (1/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Shield of Shadows (20% concealment & +4 deflection AC)", "name" => "Shield of Shadows" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Spell Power (+2 CL/DC) & Shadow Walk (1/day)", "name" => "Spell Power +2 & Shadow Walk" },
      { "level" => 10, "stat" => "specAbil", "value" => "Spell Power (+3 CL/DC) & Greater Shadow Double (2/day)", "name" => "Spell Power +3 & Greater Shadow Double" }
    ]
  },
  {
    name: "Zhentarim Spy",
    key: "zhentarim_spy",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb decipher_script diplomacy disable_device
      disguise escape_artist forgery gather_information hide intimidate
      knowledge_local listen move_silently open_lock profession search
      sense_motive sleight_of_hand spot tumble use_magic_device use_rope
    ],
    prerequisites: "Any non-good alignment, Bluff 8 ranks, Disguise 8 ranks, Forgery 4 ranks, Gather Information 4 ranks, Deceitful, Iron Will",
    description: "Deep-cover Black Network double agent who adopts flawless Cover Identities, fools alignment and truth-detecting magic, strikes with Sneak Attack, and escapes detection via Slippery Mind.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Cover Identity (1st — +4 Bluff/Disguise/Forgery/Gather Info) & Undetectable Alignment", "name" => "Cover Identity (1st) & Undetectable Alignment" },
      { "level" => 2, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6 & Uncanny Dodge" },
      { "level" => 3, "stat" => "specAbil", "value" => "Cover Identity (2nd) & Fool Scrying (Nondetection & false divination readings)", "name" => "Cover Identity (2nd) & Fool Scrying" },
      { "level" => 4, "stat" => "specAbil", "value" => "Slippery Mind & Glibness (1/day)", "name" => "Slippery Mind & Glibness" },
      { "level" => 5, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6 & Deep Cover (immune to Zone of Truth/Discern Lies/Mind-Reading)" }
    ]
  }
]

CharacterClassSeeder.seed_book("Player's Guide to Faerûn", players_guide_to_faerun_classes)
