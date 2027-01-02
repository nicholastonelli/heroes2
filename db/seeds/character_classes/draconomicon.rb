# db/seeds/character_classes/draconomicon.rb
draconomicon_classes = [
  {
    name: "Dragon Rider",
    key: "dragon_rider",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration diplomacy handle_animal intimidate jump
      knowledge_arcana listen ride speak_language spot
    ],
    prerequisites: "BAB +5, Diplomacy 4 ranks, Ride 8 ranks, Speak Draconic, Mounted Combat, must have befriended a dragon mount",
    description: "Aerial dragoon with full BAB and d10 Hit Dice who forms a telepathic bond with a true dragon mount, boosts its aerial maneuverability, and executes devastating mounted flyby attacks.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Dragon Mount & Aerial Mount (+2 Ride & no penalty casting/fighting airborne)", "name" => "Dragon Mount & Aerial Mount" },
      { "level" => 2, "stat" => "specAbil", "value" => "Flyby Attack (Bonus Feat for mount) & Share Saving Throws", "name" => "Flyby Attack & Share Saves" },
      { "level" => 3, "stat" => "specAbil", "value" => "Improved Aerial Maneuverability (+1 step for mount) & Telepathic Link (1 mile)", "name" => "Improved Maneuverability & Telepathy" },
      { "level" => 4, "stat" => "specAbil", "value" => "Winged Defense (+4 cover AC while mounted)", "name" => "Winged Defense" },
      { "level" => 5, "stat" => "specAbil", "value" => "Snatch / Crush (Bonus Feat for mount) & Dragon Ride Mastery (take 10 on Ride)", "name" => "Dragon Ride Mastery" }
    ]
  },
  {
    name: "Dragonslayer",
    key: "dragonslayer",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft jump knowledge_arcana ride spellcraft swim
    ],
    prerequisites: "BAB +5, Knowledge (arcana) 2 ranks, Dodge, Iron Will, proficiency with all martial weapons and all armor",
    description: "Armored wyrm-hunter (5/10 arcane or divine spellcasting) with full BAB and d10 Hit Dice who becomes immune to frightful presence, pierces dragon scales and energy resistance, and deals extra damage to dragons.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Aura of Courage (immune to frightful presence) & Damage Bonus (+1/+2/+3/+4/+5 vs dragons)", "name" => "Aura of Courage & Dragon Damage +1" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Dodge Bonus (+1/+2/+3 AC vs dragons)", "name" => "Dodge Bonus +1 vs Dragons" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Overcome Damage Reduction (weapons bypass dragon DR/magic) & Damage Bonus +2", "name" => "Overcome DR & Dragon Damage +2" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Resistance to Energy 10 (acid/cold/electricity/fire)", "name" => "Energy Resistance 10" },
      { "level" => 5,  "stat" => "specAbil", "value" => "True Strike (1/day as swift/free action) & Damage Bonus +3", "name" => "True Strike & Dragon Damage +3" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Dodge Bonus (+2 AC vs dragons)", "name" => "Dodge Bonus +2 vs Dragons" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Pierce Energy Resistance (spells ignore 10 points of dragon resistance) & Damage Bonus +4", "name" => "Pierce Energy Resistance & Damage +4" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Resistance to Energy 20", "name" => "Energy Resistance 20" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Damage Bonus (+5 vs dragons)", "name" => "Dragon Damage +5" },
      { "level" => 10, "stat" => "specAbil", "value" => "Reflect Breath Weapon (1/day) & Dodge Bonus (+3 AC vs dragons)", "name" => "Reflect Breath Weapon" }
    ]
  },
  {
    name: "Dragonsong Lyrist",
    key: "dragonsong_lyrist",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      appraise bluff concentration craft diplomacy gather_information
      knowledge_arcana knowledge_history listen perform profession
      sense_motive speak_language spellcraft
    ],
    prerequisites: "Knowledge (arcana) 4 ranks, Perform (any) 10 ranks, Speak Draconic, Dragonsong, Bardic Music class feature",
    description: "Draconic bard (3/5 arcane spellcasting) who stacks levels for Bardic Music and performs ancient draconic ballads (Song of Strength, Song of Compulsion, Song of Flight, and Song of Fear).",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Bardic Music Stack & Dragonsong (Song of Strength — +4 Str to allies)", "name" => "Dragonsong (Song of Strength)" },
      { "level" => 2, "stat" => "specAbil", "value" => "Song of Compulsion (Suggestion / Mass Suggestion via Perform)", "name" => "Song of Compulsion" },
      { "level" => 3, "stat" => "specAbil", "value" => "Song of Flight (grant Fly 60 ft. to allies)", "name" => "Song of Flight" },
      { "level" => 4, "stat" => "specAbil", "value" => "Song of Fear (Frightful Presence aura)", "name" => "Song of Fear" },
      { "level" => 5, "stat" => "specAbil", "value" => "Greater Dragonsong (+2 DC on all songs & perform two songs simultaneously)", "name" => "Greater Dragonsong" }
    ]
  },
  {
    name: "Dragonstalker",
    key: "dragonstalker",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      balance climb craft disable_device escape_artist gather_information
      hide jump knowledge_arcana listen move_silently open_lock
      search sense_motive spot survival tumble use_rope
    ],
    prerequisites: "BAB +5, Hide 8 ranks, Knowledge (arcana) 4 ranks, Move Silently 8 ranks, Search 4 ranks, Blind-Fight, Track",
    description: "Stealthy dragon-slaying infiltrator with full BAB who masks their scent and blindsense signature from dragons, disarms hoard traps, and strikes wyrms with Sneak Attack.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Hunting Bonus (+1/+2/+3/+4/+5 Bluff/Listen/Search/Spot/Survival vs dragons)", "name" => "Hunting Bonus +1" },
      { "level" => 2,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6 (vs Dragons)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Foil Blindsense (Hide/Move Silently bypasses dragon Blindsense & Scent)", "name" => "Foil Blindsense" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Ignore Frightful Presence & Hunting Bonus +2", "name" => "Ignore Frightful Presence" },
      { "level" => 5,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6 (vs Dragons)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Hide in Plain Sight (vs Dragons)", "name" => "Hide in Plain Sight" },
      { "level" => 8,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6 (vs Dragons)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Dragonbane Strike (sneak attack deals double dice vs dragons)", "name" => "Dragonbane Strike" }
    ]
  },
  {
    name: "Hoardstealer",
    key: "hoardstealer",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 8,
    class_skills: %w[
      appraise balance bluff climb decipher_script disable_device disguise
      escape_artist gather_information hide jump knowledge_arcana listen
      move_silently open_lock search sense_motive sleight_of_hand spot
      swim tumble use_magic_device use_rope
    ],
    prerequisites: "Appraise 8 ranks, Disable Device 8 ranks, Hide 8 ranks, Move Silently 8 ranks, Open Lock 8 ranks, Search 8 ranks, Trapfinding",
    description: "Master vault-breaker with independent 1st- to 4th-level arcane utility spells (Int-based) who locates treasure hoards from miles away, bypasses magical wards, and slips through Deep Pockets.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Treasure Sense (30 ft. + 10 ft./level) & Trap Sense +1", "name" => "Treasure Sense & Trap Sense +1" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Darkvision 60 ft. & Deep Pockets (extradimensional loot pouch)", "name" => "Darkvision & Deep Pockets" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Hide from Dragons (1/day)", "name" => "Hide from Dragons" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Trap Sense +2 & Skill Mastery (Appraise, Disable Device, Open Lock, Search)", "name" => "Trap Sense +2 & Skill Mastery" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Treasure Sense (locate specific valuables within 1 mile)", "name" => "Greater Treasure Sense" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Trap Sense +3 & Nondetection (permanent)", "name" => "Trap Sense +3 & Nondetection" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Ethereal Jaunt (1/day)", "name" => "Ethereal Jaunt" },
      { "level" => 10, "stat" => "specAbil", "value" => "Hoard Teleport (Teleport out of dragon lair with full loot)", "name" => "Hoard Teleport" }
    ]
  },
  {
    name: "Initiate of the Draconic Mysteries",
    key: "initiate_of_the_draconic_mysteries",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb concentration diplomacy escape_artist hide jump
      knowledge_arcana knowledge_religion listen move_silently profession
      sense_motive speak_language spot swim tumble
    ],
    prerequisites: "Any lawful alignment, Concentration 8 ranks, Jump 8 ranks, Knowledge (arcana) 8 ranks, Knowledge (religion) 4 ranks, Tumble 8 ranks, Alertness, Improved Unarmed Strike, Power Attack, Speak Draconic, Evasion",
    description: "Draconic martial mystic who stacks levels for monk unarmed damage/AC/speed, gains claws and Keen Senses, strikes with Dragon Fangs and Ki Strike (Adamantine), and transforms into a Dragon.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Monk Abilities Stack & Keen Senses (Low-Light Vision & Darkvision 60 ft.)", "name" => "Monk Stack & Keen Senses" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Evasion / Improved Evasion & Dragon Claws (slashing unarmed damage)", "name" => "Improved Evasion & Dragon Claws" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Spell Resistance (15 + class level)", "name" => "Spell Resistance" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Frightful Presence", "name" => "Frightful Presence" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Ki Strike (Adamantine)", "name" => "Ki Strike (Adamantine)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Blindsight 60 ft.", "name" => "Blindsight 60 ft." },
      { "level" => 9,  "stat" => "specAbil", "value" => "Dragon Fang (+2d6 force/energy damage on unarmed strikes)", "name" => "Dragon Fang" },
      { "level" => 10, "stat" => "specAbil", "value" => "Timeless Body & Dragon Shape (transform into Adult Dragon 1/day)", "name" => "Timeless Body & Dragon Shape" }
    ]
  },
  {
    name: "Platinum Knight",
    key: "platinum_knight",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy handle_animal heal intimidate
      knowledge_arcana knowledge_religion ride sense_motive speak_language
    ],
    prerequisites: "Lawful Good, Neutral Good, or Lawful Neutral, Patron: Bahamut, BAB +5, Diplomacy 4 ranks, Knowledge (arcana) 4 ranks, Knowledge (religion) 2 ranks, Speak Draconic",
    description: "Holy paladin-crusader of Bahamut (5/10 divine spellcasting) with full BAB and d10 Hit Dice who smites evil dragons, radiates an Aura of Courage, and resists draconic breath weapons.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Detect Evil Dragons (at will) & Smite Evil Dragon (1/day, +Cha attack, +class level damage)", "name" => "Detect & Smite Evil Dragon (1/day)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Aura of Courage & Platinum Scales (+1/+2/+3 natural armor)", "name" => "Aura of Courage & Platinum Scales +1" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Dragonbane Weapon (held weapon gains Evil Dragon Bane property)", "name" => "Dragonbane Weapon" },
      { "level" => 4,  "stat" => "specAbil", "value" => "True Seeing (1/day)", "name" => "True Seeing" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Smite Evil Dragon (2/day) & Platinum Scales (+2 natural armor)", "name" => "Smite Evil Dragon (2/day) & Scales +2" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Resistance to Dragon Breath (+4 saves & evasion vs breath weapons)", "name" => "Resistance to Dragon Breath" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Platinum Scales (+3 natural armor)", "name" => "Platinum Scales +3" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Smite Evil Dragon (3/day)", "name" => "Smite Evil Dragon (3/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Aspect of Bahamut (1/day — Platinum Dragon Form / Frightful Presence)", "name" => "Aspect of Bahamut" }
    ]
  },
  {
    name: "Sacred Warder of Bahamut",
    key: "sacred_warder_of_bahamut",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal knowledge_arcana knowledge_religion
      profession sense_motive speak_language spellcraft
    ],
    prerequisites: "Lawful Good or Neutral Good, Patron: Bahamut, Knowledge (arcana) 4 ranks, Knowledge (religion) 8 ranks, Speak Draconic, ability to cast 3rd-level divine spells",
    description: "Draconic protector-priest of the Platinum Dragon (8/10 divine spellcasting) who shields allies with scales of platinum force, wards against breath weapons, and channels metallic dragon blessings.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Scale Shield (+2 sacred AC to self and adjacent allies) & Metallic Affinity", "name" => "Scale Shield & Metallic Affinity" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Ward Against Breath Weapons (10-ft. energy resistance 10 aura)", "name" => "Ward Against Breath Weapons" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Dragon's Blessing (grant metallic dragon breath weapon or wings to ally 1/day)", "name" => "Dragon's Blessing" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Greater Scale Shield (+4 sacred AC) & Repel Evil Dragons", "name" => "Greater Scale Shield" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Sanctuary of the Platinum Wyrm (Globe of Invulnerability / Hallow aura)", "name" => "Sanctuary of the Platinum Wyrm" },
      { "level" => 10, "stat" => "specAbil", "value" => "Platinum Apotheosis (Half-Dragon [Platinum] traits & DR 10/evil)", "name" => "Platinum Apotheosis" }
    ]
  },
  {
    name: "Talon of Tiamat",
    key: "talon_of_tiamat",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff climb concentration craft diplomacy intimidate jump
      knowledge_arcana knowledge_religion ride speak_language spellcraft
    ],
    prerequisites: "Lawful Evil, Neutral Evil, or Chaotic Evil, Patron: Tiamat, BAB +5, Bluff 4 ranks, Intimidate 4 ranks, Knowledge (arcana) 2 ranks, Speak Draconic",
    description: "Chromatic dragon-cultist (5/10 arcane or divine spellcasting) with full BAB who cycles through all five chromatic dragon breath weapons (Black, Green, Blue, White, Red) and gains Frightful Presence.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Breath Weapon (1/day — Acid Line, Black Dragon) & Voice of the Dragon (+2 Bluff/Diplomacy/Intimidate)", "name" => "Breath Weapon (Acid Line) & Voice of the Dragon" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Keen Senses (Darkvision 60 ft. & Blindsense 30 ft.)", "name" => "Keen Senses & Blindsense" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Breath Weapon (2/day — Gas Cone, Green Dragon)", "name" => "Breath Weapon (Gas Cone)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Frightful Presence", "name" => "Frightful Presence" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Breath Weapon (3/day — Lightning Line, Blue Dragon) & Immunity to Paralysis/Sleep", "name" => "Breath Weapon (Lightning Line)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Breath Weapon (4/day — Cold Cone, White Dragon)", "name" => "Breath Weapon (Cold Cone)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Dominate Dragon (1/day)", "name" => "Dominate Dragon" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Breath Weapon (5/day — Fire Cone, Red Dragon)", "name" => "Breath Weapon (Fire Cone)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Dragon Apotheosis (Half-Dragon template, wings, natural armor +4)", "name" => "Dragon Apotheosis" }
    ]
  },
  {
    name: "Vassal of Bahamut",
    key: "vassal_of_bahamut",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy handle_animal intimidate
      knowledge_arcana knowledge_religion ride sense_motive speak_language
    ],
    prerequisites: "Lawful Good, Patron: Bahamut, BAB +7, Craft (armorsmithing) 5 ranks, Diplomacy 5 ranks, Speak Draconic, Sacred Vow, Vow of Obedience, must have slain a juvenile or older evil dragon single-handedly",
    description: "Platinum-armored dragon-slayer with full BAB, d10 Hit Dice, and independent 1st- to 4th-level divine spells who wears enchanted Platinum Dragonscale armor, shares wealth with Bahamut, and strikes with Dragon Wrack.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Dragon Wrack (+1d6/+2d6/+3d6/+4d6/+5d6 damage vs evil dragons) & Platinum Armor", "name" => "Dragon Wrack (+1d6) & Platinum Armor" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Shared Wealth & Bonus Feat (2nd)", "name" => "Shared Wealth & Bonus Feat" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Dragon Wrack (+2d6 damage vs evil dragons)", "name" => "Dragon Wrack (+2d6)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Dragon Sense (Blindsense 30 ft. & Darkvision 60 ft.)", "name" => "Dragon Sense" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Dragon Wrack (+3d6 damage) & Bonus Feat (5th)", "name" => "Dragon Wrack (+3d6) & Bonus Feat" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Dragon Wrack (+4d6 damage) & Impervious Platinum Armor (+5 heavy fortification)", "name" => "Dragon Wrack (+4d6) & Impervious Armor" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Bonus Feat (8th)", "name" => "Bonus Feat (8th)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Dragon Wrack (+5d6 damage vs evil dragons)", "name" => "Dragon Wrack (+5d6)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Platinum Dragon Wings (Fly 60 ft., good) & Dragon Wrack (ignores evil dragon DR)", "name" => "Platinum Wings & True Dragon Wrack" }
    ]
  }
]

CharacterClassSeeder.seed_book("Draconomicon", draconomicon_classes)
