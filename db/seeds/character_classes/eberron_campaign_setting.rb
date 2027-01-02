# db/seeds/character_classes/eberron_campaign_setting.rb
eberron_campaign_setting_classes = [
  {
    name: "Artificer",
    key: "artificer",
    category: "Base",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      appraise concentration craft disable_device knowledge_arcana
      knowledge_architecture knowledge_planes open_lock profession
      search spellcraft use_magic_device
    ],
    prerequisites: nil,
    description: "Arcane engineer and magic-item crafter who imbues weapons, armor, and items with temporary Infusions (1st–6th level), draws upon a dedicated Craft Reserve of XP, crafts any magic item via Use Magic Device checks, and drains items to recover XP.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Artificer Knowledge, Artisan Bonus, Disable Trap, Item Creation, & Scribe Scroll", "name" => "Item Creation, Artisan Bonus & Scribe Scroll" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Brew Potion (Bonus Feat)", "name" => "Brew Potion" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Craft Wondrous Item (Bonus Feat)", "name" => "Craft Wondrous Item" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Craft Homunculus & Bonus Feat (4th)", "name" => "Craft Homunculus & Bonus Feat (4th)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Craft Magic Arms and Armor (Bonus Feat) & Retain Essence (salvage XP from items)", "name" => "Craft Magic Arms and Armor & Retain Essence" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Craft Wand (Bonus Feat) & Metamagic Spell Trigger", "name" => "Craft Wand & Metamagic Spell Trigger" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Bonus Feat (8th)", "name" => "Bonus Feat (8th)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Craft Rod (Bonus Feat)", "name" => "Craft Rod" },
      { "level" => 11, "stat" => "specAbil", "value" => "Metamagic Spell Completion", "name" => "Metamagic Spell Completion" },
      { "level" => 12, "stat" => "specAbil", "value" => "Craft Staff (Bonus Feat) & Bonus Feat (12th)", "name" => "Craft Staff & Bonus Feat (12th)" },
      { "level" => 13, "stat" => "specAbil", "value" => "Skill Mastery (Spellcraft, Use Magic Device)", "name" => "Skill Mastery" },
      { "level" => 14, "stat" => "specAbil", "value" => "Forge Ring (Bonus Feat)", "name" => "Forge Ring" },
      { "level" => 16, "stat" => "specAbil", "value" => "Bonus Feat (16th)", "name" => "Bonus Feat (16th)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Bonus Feat (20th)", "name" => "Bonus Feat (20th)" }
    ]
  },
  {
    name: "Dragonmark Heir",
    key: "dragonmark_heir",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      appraise bluff concentration diplomacy gather_information
      intimidate knowledge_arcana knowledge_local knowledge_nobility
      profession sense_motive speak_language spellcraft
    ],
    prerequisites: "Member of a dragonmarked race and house, any two skills at 7 ranks each, Least Dragonmark (or Favored in House)",
    description: "Noble scion of one of Khorvaire's Twelve Dragonmarked Houses who rapidly unlocks Lesser and Greater Dragonmarks, gains extra daily uses of mark spell-like abilities, and channels Dragonmark Grace.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "House Status (+2/+4 Diplomacy/Gather Information/Intimidate) & Lesser Dragonmark", "name" => "House Status & Lesser Dragonmark" },
      { "level" => 2, "stat" => "specAbil", "value" => "Additional Action Points (+2) & Improved Least Dragonmark (+1 use/day)", "name" => "Improved Least Dragonmark" },
      { "level" => 3, "stat" => "specAbil", "value" => "Greater Dragonmark", "name" => "Greater Dragonmark" },
      { "level" => 4, "stat" => "specAbil", "value" => "Improved Lesser Dragonmark (+1 use/day)", "name" => "Improved Lesser Dragonmark" },
      { "level" => 5, "stat" => "specAbil", "value" => "Improved Greater Dragonmark (+1 use/day) & Dragonmark Mastery (+2 CL)", "name" => "Improved Greater Dragonmark & Mastery" }
    ]
  },
  {
    name: "Eldeen Ranger",
    key: "eldeen_ranger",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      climb concentration craft handle_animal heal hide jump
      knowledge_dungeoneering knowledge_geography knowledge_nature
      listen move_silently profession ride search spot survival swim use_rope
    ],
    prerequisites: "BAB +5, Knowledge (nature) 8 ranks, Survival 8 ranks, Track, Favored Enemy (aberrations, magical beasts, or undead)",
    description: "Warden of the Eldeen Reaches (9/10 ranger spellcasting) who pledges to one of the five Druidic Sects (Ashbound, Children of Winter, Gatekeepers, Greensingers, or Wardens of the Wood) for specialized anti-aberration, fey, or undead powers.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Druidic Sect Bond (1st Sect Power) & Nature Sense (+2 Knowledge [nature]/Survival)", "name" => "Druidic Sect Bond (1st) & Nature Sense" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Favored Enemy (+2)", "name" => "Favored Enemy (+2)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Resist Nature's Lure (+4 saves vs fey/aberrations)", "name" => "Resist Nature's Lure" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Druidic Sect Bond (2nd Sect Power)", "name" => "Druidic Sect Bond (2nd)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Favored Enemy (+4)", "name" => "Favored Enemy (+4)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Druidic Sect Bond (3rd Sect Power)", "name" => "Druidic Sect Bond (3rd)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Druidic Sect Bond (4th Sect Power) & Favored Enemy (+6)", "name" => "Druidic Sect Bond (4th) & Favored Enemy (+6)" }
    ]
  },
  {
    name: "Exorcist of the Silver Flame",
    key: "exorcist_of_the_silver_flame",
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
    prerequisites: "Lawful Good, Knowledge (the planes) 5 ranks, Knowledge (religion) 8 ranks, ability to cast 1st-level divine spells (including Protection from Evil)",
    description: "Thrane demon-hunter (9/10 divine spellcasting) who channels the purifying Silver Flame to expel possessing fiends, turn undead/evil outsiders, ignite weapons with sacred fire, and wield Silver Exorcism.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Exorcism & Resist Possession (+4 sacred saves vs possession/charm/compulsion)", "name" => "Exorcism & Resist Possession" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Detect Evil (at will) & Turn Undead Stack", "name" => "Detect Evil & Turn Undead" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Weapon of the Silver Flame (weapon counts as good/silver +1d6 sacred fire)", "name" => "Weapon of the Silver Flame" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Searing Light (1/day)", "name" => "Searing Light (1/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Flame of Purity (Turn/Destroy evil outsiders as undead)", "name" => "Flame of Purity" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Searing Light (2/day) & Aura of Courage", "name" => "Searing Light (2/day) & Aura of Courage" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Warding Flame (Magic Circle against Evil)", "name" => "Warding Flame" },
      { "level" => 10, "stat" => "specAbil", "value" => "Silver Exorcism (banish evil outsiders with Word of Recall / Holy Aura)", "name" => "Silver Exorcism" }
    ]
  },
  {
    name: "Extreme Explorer",
    key: "extreme_explorer",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance climb craft decipher_script disable_device
      escape_artist gather_information jump knowledge_dungeoneering
      knowledge_geography listen open_lock search spot survival swim tumble use_rope
    ],
    prerequisites: "BAB +3, Climb 4 ranks, Jump 4 ranks, Search 4 ranks, Survival 4 ranks, Action Boost",
    description: "Pulp dungeon-delver of Xen'drik and Sharn who maximizes Action Points for daring escapes, dodges deadly traps with Evasion, and snatches extra actions via Extreme Hustle.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Additional Action Points (+2), Evasion, & Trap Sense +1", "name" => "Evasion & Trap Sense +1" },
      { "level" => 2, "stat" => "specAbil", "value" => "Bonus Feat (Exploration/Mobility)", "name" => "Bonus Feat (2nd)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Extreme Hustle (spend 1 action point for extra move action) & Trap Sense +2", "name" => "Extreme Hustle & Trap Sense +2" },
      { "level" => 4, "stat" => "specAbil", "value" => "Bonus Feat (Exploration/Mobility)", "name" => "Bonus Feat (4th)" },
      { "level" => 5, "stat" => "specAbil", "value" => "Extreme Action (spend 1 action point for extra standard action)", "name" => "Extreme Action" }
    ]
  },
  {
    name: "Heir of Siberys",
    key: "heir_of_siberys",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      appraise bluff concentration diplomacy gather_information
      intimidate knowledge_arcana knowledge_local knowledge_nobility
      profession sense_motive speak_language spellcraft
    ],
    prerequisites: "Member of a dragonmarked race, any two skills at 15 ranks each, Heroic Spirit, must NOT possess a Least, Lesser, or Greater Dragonmark",
    description: "Awakened vessel of a legendary Siberys Dragonmark (2/3 arcane or divine spellcasting) who manifests colossal house spell-like abilities (such as Storm of Vengeance, Foresight, or True Resurrection).",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Additional Action Points (+3) & Siberys Mark (1/day, 7th–9th level house SLA)", "name" => "Siberys Mark (1/day)" },
      { "level" => 2, "stat" => "specAbil", "value" => "Bonus Feat (Dragonmark / Action Point)", "name" => "Bonus Feat (2nd)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Improved Siberys Mark (2/day, +2 CL)", "name" => "Improved Siberys Mark (2/day)" }
    ]
  },
  {
    name: "Master Inquisitive",
    key: "master_inquisitive",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise bluff climb decipher_script diplomacy disguise
      forgery gather_information hide intimidate jump knowledge_local
      listen move_silently open_lock profession search sense_motive
      sleight_of_hand spot use_rope
    ],
    prerequisites: "Gather Information 6 ranks, Search 6 ranks, Sense Motive 6 ranks, Investigate",
    description: "Sharn detective and forensic sleuth who uncovers hidden clues, pierces lies and illusions with True Seeing, interrogates suspects effortlessly, and tracks fugitives.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Zone of Truth (1/day) & Contact (1st Informant)", "name" => "Zone of Truth & Contact (1st)" },
      { "level" => 2, "stat" => "specAbil", "value" => "Bonus Feat (Investigative/Social)", "name" => "Bonus Feat (2nd)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Discern Lies (1/day) & Contact (2nd Informant)", "name" => "Discern Lies & Contact (2nd)" },
      { "level" => 4, "stat" => "specAbil", "value" => "Bonus Feat (Investigative/Social)", "name" => "Bonus Feat (4th)" },
      { "level" => 5, "stat" => "specAbil", "value" => "True Seeing (1/day) & Contact (3rd Informant)", "name" => "True Seeing & Contact (3rd)" }
    ]
  },
  {
    name: "Warforged Juggernaut",
    key: "warforged_juggernaut",
    category: "Prestige",
    hit_die: 12,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb craft intimidate jump swim
    ],
    prerequisites: "Warforged race, BAB +5, Adamantine Body, Improved Bull Rush, Power Attack",
    description: "Unstoppable spiked living-construct dreadnought with d12 Hit Dice and full BAB who tramples foes with Armor Spikes, gains superior charge damage, and becomes immune to mind-affecting effects, critical hits, and death effects.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Armor Spikes (1d6), Expert Bull Rush (+1/+2), & Reserve (immune to nonlethal damage)", "name" => "Armor Spikes & Expert Bull Rush" },
      { "level" => 2, "stat" => "specAbil", "value" => "Charge Bonus (+1 attack on charge) & Extended Charge (+5 ft. charge speed)", "name" => "Charge Bonus (+1) & Extended Charge" },
      { "level" => 3, "stat" => "specAbil", "value" => "Construct Perfection I (immune to mind-affecting spells/abilities) & Healing Immunity", "name" => "Construct Perfection I (Mind Immunity)" },
      { "level" => 4, "stat" => "specAbil", "value" => "Construct Perfection II (immune to critical hits & sneak attacks) & Superior Bull Rush (+1d8 spike damage)", "name" => "Construct Perfection II (Crit Immunity)" },
      { "level" => 5, "stat" => "specAbil", "value" => "Construct Perfection III (immune to death effects/necromancy/ability drain) & Charge Bonus (+2)", "name" => "Construct Perfection III (Death Immunity)" }
    ]
  },
  {
    name: "Weretouched Master",
    key: "weretouched_master",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb handle_animal hide intimidate jump knowledge_nature
      listen move_silently spot survival swim
    ],
    prerequisites: "Shifter race, BAB +4, Knowledge (nature) 5 ranks, Survival 8 ranks, any two shifter feats",
    description: "Lycanthrope-descended shifter with full BAB who deepens their shifting heritage (Bear, Boar, Rat, Tiger, Wolf, or Wolverine), gaining bonus shifter feats, Frightful Shifting, and full Hybrid/Animal Alternate Form.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Weretouched I (Lycanthrope Heritage & +2 Str/Dex/Con boost while shifting)", "name" => "Weretouched I" },
      { "level" => 2, "stat" => "specAbil", "value" => "Bonus Shifter Feat (2nd)", "name" => "Bonus Shifter Feat (2nd)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Weretouched II (Animal Hybrid Features — claws/bite/pounce/trip)", "name" => "Weretouched II" },
      { "level" => 4, "stat" => "specAbil", "value" => "Frightful Shifting (demoralize foes upon shifting) & Bonus Shifter Feat (4th)", "name" => "Frightful Shifting & Bonus Shifter Feat" },
      { "level" => 5, "stat" => "specAbil", "value" => "Weretouched III (Alternate Form — full hybrid or animal transformation)", "name" => "Weretouched III (Alternate Form)" }
    ]
  }
]

CharacterClassSeeder.seed_book("Eberron Campaign Setting", eberron_campaign_setting_classes)
