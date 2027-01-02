# db/seeds/character_classes/races_of_stone.rb
races_of_stone_classes = [
  {
    name: "Battlesmith",
    key: "battlesmith",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      appraise climb concentration craft intimidate jump knowledge_religion profession
    ],
    prerequisites: "Dwarf, BAB +5, Craft (armorsmithing or weaponsmithing) 10 ranks, Craft Magic Arms and Armor, Endurance, Weapon Focus (warhammer)",
    description: "Dwarven master armorer-warrior with full BAB and d10 Hit Dice who adds Wisdom to warhammer damage, wears heavy armor with reduced check penalties, and forges legendary Runeforged arms and armor.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "One with the Hammer (+Wis to warhammer damage) & Secrets of the Forge", "name" => "One with the Hammer & Secrets of the Forge" },
      { "level" => 2, "stat" => "specAbil", "value" => "Forged in Fire (resist fire/heat) & Tempered Blood (+2 saves vs poison/disease)", "name" => "Forged in Fire & Tempered Blood" },
      { "level" => 3, "stat" => "specAbil", "value" => "Armor Mastery (reduce armor check penalty by 2, +1 max Dex)", "name" => "Armor Mastery" },
      { "level" => 4, "stat" => "specAbil", "value" => "Flesh of My Flesh (extra HP and DR 2/- when wearing self-forged armor)", "name" => "Flesh of My Flesh" },
      { "level" => 5, "stat" => "specAbil", "value" => "Master Smith (craft magic arms/armor in half time and at reduced XP/GP cost)", "name" => "Master Smith" }
    ]
  },
  {
    name: "Blade Bravo",
    key: "blade_bravo",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      balance bluff climb escape_artist hide jump listen move_silently perform spot tumble
    ],
    prerequisites: "Gnome, BAB +5, Bluff 4 ranks, Tumble 5 ranks, Combat Expertise, Weapon Finesse, Weapon Focus (rapier or short sword)",
    description: "Daring gnome duelist with full BAB who exploits size differences against larger foes, feints as a move/swift action, gains Sneak Attack, and counters giant blows with Lethal Riposte.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Flourish (+4 Bluff to feint) & Goad (Bonus Feat)", "name" => "Flourish & Goad" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Mobile Fighting (+1 dodge AC when moving 10+ ft.)", "name" => "Mobile Fighting" },
      { "level" => 3,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Size Advantage (+2/+4 dodge AC vs larger opponents)", "name" => "Size Advantage" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Improved Feint (Bonus Feat)", "name" => "Improved Feint" },
      { "level" => 6,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Small But Deadly (+4 crit confirmation vs larger foes)", "name" => "Small But Deadly" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Melee Sneak Attack (flank larger foes effortlessly)", "name" => "Melee Sneak Attack" },
      { "level" => 9,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" },
      { "level" => 10, "stat" => "specAbil", "value" => "Lethal Riposte (immediate AoO against larger foe who misses you)", "name" => "Lethal Riposte" }
    ]
  },
  {
    name: "Cragtop Archer",
    key: "cragtop_archer",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb craft hide jump knowledge_geography knowledge_nature
      listen move_silently spot survival use_rope
    ],
    prerequisites: "BAB +5, Climb 5 ranks, Spot 8 ranks, Survival 5 ranks, Far Shot, Mountain Warrior, Point Blank Shot, Precise Shot",
    description: "Alpine sniper with full BAB who fires arrows up to 15 range increments away, curves shots over total cover with Arcing Shot, and spots targets across miles.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Farsight (halve range penalties on Spot checks) & Strike the Mountain (+2 attack/damage from higher ground)", "name" => "Farsight & Strike the Mountain" },
      { "level" => 2, "stat" => "specAbil", "value" => "Crest the Summit (+4 Climb & ignore steep slope penalties)", "name" => "Crest the Summit" },
      { "level" => 3, "stat" => "specAbil", "value" => "Arcing Shot (ignore cover and fire over obstacles)", "name" => "Arcing Shot" },
      { "level" => 4, "stat" => "specAbil", "value" => "Horizon Shot (fire projectiles up to 15 range increments away)", "name" => "Horizon Shot" },
      { "level" => 5, "stat" => "specAbil", "value" => "Death from Above (auto-confirm critical hits from higher ground)", "name" => "Death from Above" }
    ]
  },
  {
    name: "Deepwarden",
    key: "deepwarden",
    category: "Prestige",
    hit_die: 12,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      balance climb craft handle_animal heal hide jump knowledge_dungeoneering
      knowledge_geography knowledge_nature listen move_silently profession
      search spot survival swim use_rope
    ],
    prerequisites: "Dwarf, BAB +5, Climb 5 ranks, Heal 5 ranks, Jump 5 ranks, Knowledge (dungeoneering) 5 ranks, Survival 5 ranks, Endurance, Track",
    description: "Subterranean dwarven ranger-guardian with d12 Hit Dice and full BAB who substitutes Constitution in place of Dexterity for Armor Class (Stone Warden), gains animal companions, and masters cavern traps.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Trackless Step & Trap Sense +1", "name" => "Trackless Step & Trap Sense +1" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Stone Warden (use Constitution modifier instead of Dexterity for AC)", "name" => "Stone Warden (Con to AC)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Animal Companion & Swift Tracker", "name" => "Animal Companion & Swift Tracker" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Awaken Stone (Stone Tell 1/day) & Trap Sense +2", "name" => "Awaken Stone & Trap Sense +2" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Stoneskin (1/day)", "name" => "Stoneskin (1/day)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Mountain Stride & Camouflage (Underground)", "name" => "Mountain Stride & Camouflage" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Trap Sense +3 & Subterranean Sight (Darkvision +30 ft.)", "name" => "Trap Sense +3 & Subterranean Sight" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Stone Shape (at will)", "name" => "Stone Shape" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Hide in Plain Sight (Underground)", "name" => "Hide in Plain Sight" },
      { "level" => 10, "stat" => "specAbil", "value" => "Earthglide (1/day) & Trap Sense +4", "name" => "Earthglide & Trap Sense +4" }
    ]
  },
  {
    name: "Divine Prankster",
    key: "divine_prankster",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb concentration craft diplomacy
      disable_device disguise escape_artist gather_information hide jump
      knowledge_arcana knowledge_local knowledge_religion listen
      move_silently open_lock perform profession search sense_motive
      sleight_of_hand spellcraft spot swim tumble use_magic_device
    ],
    prerequisites: "Gnome, Any nonlawful alignment, Bluff 4 ranks, Perform (comedy) 8 ranks, Sleight of Hand 4 ranks, Trickery domain (or Bardic Music), ability to cast 2nd-level divine spells",
    description: "Trickster priest of Garl Glittergold (10/10 divine spellcasting) who stacks levels for Bardic Music and Turn Undead, infuriates foes with Comedic Performances, and turns enemies' attacks against themselves.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Bardic Music Stack & Comedic Performance (Enrage Enemies)", "name" => "Comedic Performance (Enrage Enemies)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Divine Prank (+2 Bluff/Disguise/Hide/Sleight of Hand) & Turn Undead Stack", "name" => "Divine Prank & Turn Undead Stack" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Comedic Performance (Inspire Silliness — penalty to enemy Will saves)", "name" => "Inspire Silliness" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Zigzag (50% miss chance against ranged attacks & charges)", "name" => "Zigzag" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Comedic Performance (Confusion)", "name" => "Comedic Performance (Confusion)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Fool's Luck (reroll failed d20 check 1/day)", "name" => "Fool's Luck" },
      { "level" => 10, "stat" => "specAbil", "value" => "Killing Joke (1/day, Phantasmal Killer via comedy performance)", "name" => "Killing Joke" }
    ]
  },
  {
    name: "Earth Dreamer",
    key: "earth_dreamer",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft knowledge_arcana knowledge_dungeoneering
      knowledge_nature knowledge_planes knowledge_religion profession spellcraft survival
    ],
    prerequisites: "Knowledge (dungeoneering) 4 ranks, Knowledge (nature) 8 ranks, Earth Sense, ability to cast 4th-level spells (including at least two earth spells and two divination spells)",
    description: "Geomantic oracle (5/5 arcane or divine spellcasting) who sees directly through solid stone and earth (Earth Sight), gains Tremorsense, and phases effortlessly through walls with Earth Glide.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Earth Friend (+4 Diplomacy/Wild Empathy with earth creatures) & Earth Dream (Commune with Nature 1/day)", "name" => "Earth Friend & Earth Dream" },
      { "level" => 2, "stat" => "specAbil", "value" => "Earth Sight (see through solid stone and earth up to 30 ft.)", "name" => "Earth Sight" },
      { "level" => 3, "stat" => "specAbil", "value" => "Tremorsense 30 ft.", "name" => "Tremorsense 30 ft." },
      { "level" => 4, "stat" => "specAbil", "value" => "Stoneskin (1/day)", "name" => "Stoneskin (1/day)" },
      { "level" => 5, "stat" => "specAbil", "value" => "Earth Glide (move freely through solid stone and earth as a swift/move action)", "name" => "Earth Glide" }
    ]
  },
  {
    name: "Goliath Liberator",
    key: "goliath_liberator",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      balance climb craft disable_device escape_artist gather_information
      hide intimidate jump listen move_silently open_lock search
      sense_motive spot survival swim tumble use_rope
    ],
    prerequisites: "Goliath, Any nonlawful alignment, BAB +5, Escape Artist 4 ranks, Hide 4 ranks, Move Silently 4 ranks, Open Lock 4 ranks, Improved Initiative",
    description: "Freedom-fighting goliath guerrilla with full BAB who shatters chains, sneaks behind slaver lines, and unlocks Escape Artist and lockpicking mastery despite massive stature.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Breaker of Chains (+4 Escape Artist/Open Lock/Str checks to burst bonds) & Trapfinding", "name" => "Breaker of Chains & Trapfinding" },
      { "level" => 2,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Slippery Mind & Freedom of Movement (1/day)", "name" => "Slippery Mind & Freedom of Movement" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Swift Saboteur (pick locks and disable traps in half time)", "name" => "Swift Saboteur" },
      { "level" => 5,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Knock (at will)", "name" => "Knock" },
      { "level" => 8,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6 & Camouflage" },
      { "level" => 10, "stat" => "specAbil", "value" => "Mass Freedom of Movement (1/day, 30-ft. burst)", "name" => "Mass Freedom of Movement" }
    ]
  },
  {
    name: "Iron Mind",
    key: "iron_mind",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      autohypnosis climb concentration craft intimidate jump
      knowledge_psionics profession psicraft ride
    ],
    prerequisites: "Dwarf or Goliath, BAB +5, Concentration 8 ranks, Iron Will, proficiency with heavy armor, 1+ power point reserve",
    description: "Psionic heavy-armor bulwark (5/10 manifesting progression) who enters an Armored Mind trance for Damage Reduction, Energy Resistance, and total immunity to mind-affecting effects.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Armored Mind (1/day, DR 2/- & +2 Will while wearing heavy armor)", "name" => "Armored Mind (1/day, DR 2/-)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Mind Over Body (+4 saves vs mind-affecting & poison)", "name" => "Mind Over Body" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Bar the Mind (immunity to charm and compulsion)", "name" => "Bar the Mind" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Armored Mind (2/day, DR 4/-)", "name" => "Armored Mind (2/day, DR 4/-)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Energy Resistance 10 (Chosen Element)", "name" => "Energy Resistance 10" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Armored Mind (3/day, DR 6/-) & Mettle", "name" => "Armored Mind (3/day, DR 6/-) & Mettle" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Iron Will Mastery (reroll failed Will save 1/day)", "name" => "Iron Will Mastery" },
      { "level" => 10, "stat" => "specAbil", "value" => "Impervious Mind (total immunity to mind-affecting powers/spells & DR 8/-)", "name" => "Impervious Mind & DR 8/-" }
    ]
  },
  {
    name: "Peregrine Runner",
    key: "peregrine_runner",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      balance climb craft handle_animal heal hide jump knowledge_geography
      knowledge_nature listen move_silently profession spot survival swim tumble
    ],
    prerequisites: "Goliath, BAB +5, Climb 4 ranks, Jump 4 ranks, Survival 8 ranks, Endurance, Run, Track",
    description: "Alpine scout-courier (5/10 ranger spellcasting) with full BAB who bonds a Giant Falcon / Peregrine companion, gains massive overland speed, and leaps across mountain chasms.",
    features: [
      { "level" => 1,  "stat" => "speed", "type" => "enhancement", "value" => 10, "name" => "Fast Movement +10 ft. & Peregrine Companion" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Wind Stride (+4 Climb/Jump & ignore difficult mountain terrain)", "name" => "Wind Stride" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Swift Tracker & Evasion", "name" => "Swift Tracker & Evasion" },
      { "level" => 5,  "stat" => "speed", "type" => "enhancement", "value" => 10, "name" => "Fast Movement +20 ft. & Falcon's Sight (+4 Spot)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Leap of the Wind (double jump distance & Slow Fall 30 ft.)", "name" => "Leap of the Wind" },
      { "level" => 9,  "stat" => "speed", "type" => "enhancement", "value" => 10, "name" => "Fast Movement +30 ft. & Woodland Stride" },
      { "level" => 10, "stat" => "specAbil", "value" => "Wind Walk (1/day)", "name" => "Wind Walk" }
    ]
  },
  {
    name: "Runesmith",
    key: "runesmith",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      appraise concentration craft decipher_script knowledge_arcana
      knowledge_architecture knowledge_dungeoneering profession spellcraft
    ],
    prerequisites: "Dwarf, Craft (any) 8 ranks, Knowledge (arcana) 8 ranks, Spellcraft 8 ranks, Scribe Scroll, ability to prepare and cast 1st-level arcane spells",
    description: "Dwarven armored archmage (5/5 arcane spellcasting) who prepares spells as solid stone/metal Runes—eliminating somatic components and arcane spell failure in full plate and turning spells into permanent SLAs.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Rune Magic (cast arcane spells in heavy armor without somatic components or ASF)", "name" => "Rune Magic (Armored Casting)" },
      { "level" => 2, "stat" => "specAbil", "value" => "Stonecraft Rune (+2 Craft/Knowledge [architecture/dungeoneering]) & Secret Rune (1st)", "name" => "Stonecraft Rune & Secret Rune (1st)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Runic Empowerment (+1 CL on rune-prepared spells)", "name" => "Runic Empowerment (+1 CL)" },
      { "level" => 4, "stat" => "specAbil", "value" => "Share Rune (hand inscribed spell rune to ally to activate)", "name" => "Share Rune" },
      { "level" => 5, "stat" => "specAbil", "value" => "Permanent Rune (convert chosen spell up to 4th level into 2/day Spell-Like Ability)", "name" => "Permanent Rune (SLA)" }
    ]
  },
  {
    name: "Shadowcraft Mage",
    key: "shadowcraft_mage",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft disguise hide knowledge_arcana
      knowledge_planes move_silently profession spellcraft
    ],
    prerequisites: "Gnome, Bluff 4 ranks, Hide 4 ranks, Spellcraft 8 ranks, Spell Focus (illusion), ability to cast 4th-level arcane spells (including at least one shadow subschool spell)",
    description: "Master gnome illusionist (5/5 arcane spellcasting) who casts Silent Illusions effortlessly, cloaks themselves in living shadow concealment, and shapes Silent Image figments into 100%+ real Shadow Conjurations and Evocations.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Cloak of Shadow (20%–50% concealment in dim light) & Silent Illusion (free Silent Spell on illusions)", "name" => "Cloak of Shadow & Silent Illusion" },
      { "level" => 2, "stat" => "specAbil", "value" => "Extended Illusion (free Extend Spell on all illusion spells)", "name" => "Extended Illusion" },
      { "level" => 3, "stat" => "specAbil", "value" => "Shadow Illusion (spontaneously convert Silent Image into Shadow Conjuration / Shadow Evocation)", "name" => "Shadow Illusion" },
      { "level" => 4, "stat" => "specAbil", "value" => "Powerful Shadow Magic (+20% reality on all shadow spells — exceeding 100% real)", "name" => "Powerful Shadow Magic (+20% Reality)" },
      { "level" => 5, "stat" => "specAbil", "value" => "Shadow Miracles (emulate up to 8th-level conjuration/evocation spells via Shadow Illusion)", "name" => "Shadow Miracles" }
    ]
  },
  {
    name: "Stonespeaker Guardian",
    key: "stonespeaker_guardian",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      climb concentration craft diplomacy handle_animal heal
      knowledge_dungeoneering knowledge_nature listen profession
      spellcraft spot survival
    ],
    prerequisites: "Goliath, Knowledge (nature) 8 ranks, Survival 5 ranks, Earth Sense, ability to cast 3rd-level divine spells, Wild Shape class feature",
    description: "Goliath stone-druid (5/5 divine spellcasting) who stacks levels for Wild Shape, transforms into Earth Elementals, gains Stone Tell at will, and animates stone guardians.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Wild Shape Stack & Stone Tell (at will)", "name" => "Wild Shape Stack & Stone Tell" },
      { "level" => 2, "stat" => "specAbil", "value" => "Earth Elemental Wild Shape (Small, Medium, Large)", "name" => "Earth Elemental Wild Shape" },
      { "level" => 3, "stat" => "specAbil", "value" => "Meld into Stone (at will) & Tremorsense 30 ft.", "name" => "Meld into Stone & Tremorsense" },
      { "level" => 4, "stat" => "specAbil", "value" => "Huge Earth Elemental Wild Shape & Stoneskin (1/day)", "name" => "Huge Earth Elemental & Stoneskin" },
      { "level" => 5, "stat" => "specAbil", "value" => "Stone Avatar (Elder Earth Elemental Wild Shape & Animate Stone)", "name" => "Stone Avatar" }
    ]
  }
]

CharacterClassSeeder.seed_book("Races of Stone", races_of_stone_classes)
