# db/seeds/character_classes/complete_scoundrel.rb
complete_scoundrel_classes = [
  {
    name: "Avenging Executioner",
    key: "avenging_executioner",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      balance bluff climb disguise escape_artist gather_information hide
      intimidate jump listen move_silently search sense_motive spot swim tumble
    ],
    prerequisites: "BAB +5, Bluff 4 ranks, Hide 4 ranks, Intimidate 8 ranks, Move Silently 4 ranks, Sudden Strike +1d6 (or Sneak Attack +1d6), must have suffered a severe betrayal or injustice",
    description: "Grim masked avenger who inflicts Bloody Murder to demoralize foes upon dropping a target, strikes shaken targets with Sudden Strike, and paralyzes enemies with Dread Blade.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Bloody Murder & Sudden Strike +1d6 (applies vs shaken/frightened/panicked foes)", "name" => "Bloody Murder & Sudden Strike +1d6" },
      { "level" => 2, "stat" => "specAbil", "value" => "Rapid Intimidation (demoralize as move action)", "name" => "Rapid Intimidation" },
      { "level" => 3, "stat" => "specAbil", "value" => "Sudden Strike +2d6", "name" => "Sudden Strike +2d6" },
      { "level" => 4, "stat" => "specAbil", "value" => "Dread Blade (demoralize as swift action)", "name" => "Dread Blade" },
      { "level" => 5, "stat" => "specAbil", "value" => "Sudden Strike +3d6 & Grim Reaper (cowering/paralyzing fear strike)", "name" => "Sudden Strike +3d6 & Grim Reaper" }
    ]
  },
  {
    name: "Battle Trickster",
    key: "battle_trickster",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      balance bluff climb craft handle_animal jump ride swim tumble
    ],
    prerequisites: "BAB +5, Tumble 6 ranks, any two skill tricks, proficiency with at least one martial weapon",
    description: "Swashbuckling tactician who gains bonus skill tricks, extra uses of skill tricks per encounter, and bonus fighter combat feats.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Bonus Trick (1st) & Trick Fighting (+1 attack after using a skill trick)", "name" => "Bonus Trick & Trick Fighting" },
      { "level" => 2, "stat" => "specAbil", "value" => "Bonus Fighter Feat (2nd) & Bonus Trick (2nd)", "name" => "Bonus Fighter Feat & Bonus Trick" },
      { "level" => 3, "stat" => "specAbil", "value" => "Bonus Trick (3rd) & Tricky Defense (+2 AC after using a skill trick)", "name" => "Bonus Trick & Tricky Defense" }
    ]
  },
  {
    name: "Cloaked Dancer",
    key: "cloaked_dancer",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      balance bluff climb concentration diplomacy disguise escape_artist hide
      jump listen move_silently perform sense_motive sleight_of_hand spot tumble
    ],
    prerequisites: "Bluff 5 ranks, Perform (dance) 8 ranks, Sleight of Hand 5 ranks, Dodge, Mobility, ability to cast 1st-level arcane spells",
    description: "Mesmerizing veil-dancer (3/5 spellcasting) who weaves Enchanting Dances (Beguiling Dance, Wearying Dance, Frightful Dance) and strikes with Sudden Strike.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Enchanting Dance (Beguiling Dance) & Sudden Strike +1d6", "name" => "Beguiling Dance & Sudden Strike +1d6" },
      { "level" => 2, "stat" => "specAbil", "value" => "Concealing Dance (20% concealment)", "name" => "Concealing Dance" },
      { "level" => 3, "stat" => "specAbil", "value" => "Enchanting Dance (Wearying Dance) & Sudden Strike +2d6", "name" => "Wearying Dance & Sudden Strike +2d6" },
      { "level" => 4, "stat" => "specAbil", "value" => "Surprise Strike (treat target as flat-footed)", "name" => "Surprise Strike" },
      { "level" => 5, "stat" => "specAbil", "value" => "Enchanting Dance (Frightful Dance) & Sudden Strike +3d6", "name" => "Frightful Dance & Sudden Strike +3d6" }
    ]
  },
  {
    name: "Combat Trapsmith",
    key: "combat_trapsmith",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb craft disable_device escape_artist hide
      jump knowledge_architecture knowledge_dungeoneering listen move_silently
      open_lock profession search sleight_of_hand spot tumble use_rope
    ],
    prerequisites: "Craft (trapmaking) 8 ranks, Disable Device 6 ranks, Search 6 ranks, Trapfinding",
    description: "Tactical field sapper who deploys booby traps (such as Glitterburst, Flashbang, Scorcher, and Spiderweb) as a full-round or standard action in combat.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Combat Trapping (1st & 2nd) & Trap Sense +1", "name" => "Combat Trapping & Trap Sense +1" },
      { "level" => 2, "stat" => "specAbil", "value" => "Expert Trapsetter (+2 Craft [trapmaking]/Disable Device) & Skill Focus (Craft [trapmaking])", "name" => "Expert Trapsetter" },
      { "level" => 3, "stat" => "specAbil", "value" => "Combat Trapping (3rd) & Improvised Materials", "name" => "Combat Trapping (3rd) & Improvised Materials" },
      { "level" => 4, "stat" => "specAbil", "value" => "Combat Trapping (4th) & Trap Sense +2", "name" => "Combat Trapping (4th) & Trap Sense +2" },
      { "level" => 5, "stat" => "specAbil", "value" => "Combat Trapping (5th) & Hasty Trapping (deploy as standard action)", "name" => "Hasty Trapping" }
    ]
  },
  {
    name: "Fortune's Friend",
    key: "fortunes_friend",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb craft diplomacy disable_device disguise
      escape_artist gather_information hide jump listen move_silently
      open_lock perform profession search sense_motive sleight_of_hand spot swim tumble use_rope
    ],
    prerequisites: "Any one skill at 8 ranks, any two luck feats",
    description: "Implausibly lucky adventurer (3/5 spellcasting or +1d6 sneak attack) who gains bonus Luck Feats, extra daily luck rerolls, and Easy Luck.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Extra Fortune (+1 luck reroll/day) & Bonus Luck Feat (1st)", "name" => "Extra Fortune & Bonus Luck Feat (1st)" },
      { "level" => 2, "stat" => "specAbil", "value" => "Easy Luck (activate luck reroll as free action)", "name" => "Easy Luck" },
      { "level" => 3, "stat" => "specAbil", "value" => "Bonus Luck Feat (3rd) & More Luck Than Sense (+2 luck AC when unarmored)", "name" => "Bonus Luck Feat & More Luck Than Sense" },
      { "level" => 4, "stat" => "specAbil", "value" => "Fortune's Favorite (roll twice and take better result 1/day)", "name" => "Fortune's Favorite" },
      { "level" => 5, "stat" => "specAbil", "value" => "Bonus Luck Feat (5th) & Extra Fortune (+2 luck rerolls/day)", "name" => "Bonus Luck Feat & Extra Fortune +2" }
    ]
  },
  {
    name: "Gray Guard",
    key: "gray_guard",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration diplomacy disguise gather_information heal intimidate
      knowledge_local knowledge_religion ride sense_motive
    ],
    prerequisites: "Lawful Good, BAB +5, Bluff 4 ranks, Diplomacy 4 ranks, Intimidate 4 ranks, Sense Motive 4 ranks, Lay on Hands, Smite Evil",
    description: "Pragmatic paladin enforcer (5/10 divine spellcasting) given dispensation to bend the paladin code for the greater good, smiting any alignment and channeling debilitating touches.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Sacrament of Trust (looser paladin code) & Lay on Hands Stack", "name" => "Sacrament of Trust & Lay on Hands" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Debilitating Touch (1/day, inflict fatigue/sickened via Lay on Hands)", "name" => "Debilitating Touch (1/day)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Justice Blade (1/day, Smite Evil works on any non-good foe)", "name" => "Justice Blade (1/day)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Devastating Touch (inflict dazed/exhausted/nauseated)", "name" => "Devastating Touch" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Sacrament of the True Faith (no atonement XP cost)", "name" => "Sacrament of the True Faith" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Justice Blade (2/day)", "name" => "Justice Blade (2/day)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Unbound Justice (Smite any alignment at will)", "name" => "Unbound Justice" },
      { "level" => 10, "stat" => "specAbil", "value" => "Atonement (1/week as spell-like ability)", "name" => "Atonement" }
    ]
  },
  {
    name: "Magical Trickster",
    key: "magical_trickster",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      bluff concentration craft decipher_script disable_device disguise
      escape_artist hide knowledge_arcana move_silently open_lock
      sleight_of_hand spellcraft tumble use_magic_device
    ],
    prerequisites: "Sleight of Hand 6 ranks, Spellcraft 6 ranks, any two skill tricks, any metamagic feat, ability to cast 2nd-level arcane spells",
    description: "Arcane prestidigitator (2/3 spellcasting) who gains bonus skill tricks, casts metamagic spells spontaneously by expending skill tricks, and conceals spellcasting.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Bonus Trick (1st) & Spontaneous Trickster (apply metamagic without higher slot via skill trick)", "name" => "Bonus Trick & Spontaneous Trickster" },
      { "level" => 2, "stat" => "specAbil", "value" => "Bonus Metamagic Feat (2nd) & Bonus Trick (2nd)", "name" => "Bonus Metamagic Feat & Bonus Trick" },
      { "level" => 3, "stat" => "specAbil", "value" => "Bonus Trick (3rd) & Tricky Magic (+2 CL/DC when using a skill trick)", "name" => "Bonus Trick & Tricky Magic" }
    ]
  },
  {
    name: "Malconvoker",
    key: "malconvoker",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft diplomacy intimidate knowledge_arcana
      knowledge_planes knowledge_religion sense_motive speak_language spellcraft
    ],
    prerequisites: "Any nongood/nonevil or good alignment (non-evil), Bluff 4 ranks, Knowledge (the planes) 4 ranks, Augment Summoning, Spell Focus (conjuration), Speak Infernal/Abyssal, ability to cast Summon Monster III",
    description: "Good-aligned demonologist (8/9 spellcasting) who binds evil fiends to fight evil, doubles summoned evil creatures via Fiendish Legion, and bluffs planar allies into servitude.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Deceptive Summons (Bluff check grants +2 HP/HD, +2 damage, extended duration)", "name" => "Deceptive Summons" },
      { "level" => 2, "stat" => "specAbil", "value" => "Planar Binding (add Planar Binding spells to class list)", "name" => "Planar Binding" },
      { "level" => 3, "stat" => "specAbil", "value" => "Skill Focus (Bluff) & Unrestricted Conjuration (ignore evil spell alignment descriptor)", "name" => "Skill Focus (Bluff) & Unrestricted Conjuration" },
      { "level" => 4, "stat" => "specAbil", "value" => "Deceptive Summons (Fury: +2 attack/saves)", "name" => "Deceptive Summons (Fury)" },
      { "level" => 5, "stat" => "specAbil", "value" => "Fiendish Legion (summon two evil creatures instead of one)", "name" => "Fiendish Legion" },
      { "level" => 6, "stat" => "specAbil", "value" => "Deceptive Summons (Resistance: +4 saves vs banish/dispel)", "name" => "Deceptive Summons (Resistance)" },
      { "level" => 7, "stat" => "specAbil", "value" => "Improved Calling (+2 Cha check on Planar Binding)", "name" => "Improved Calling" },
      { "level" => 8, "stat" => "specAbil", "value" => "Deceptive Summons (Willpower)", "name" => "Deceptive Summons (Willpower)" },
      { "level" => 9, "stat" => "specAbil", "value" => "Safe Summoning (summoned evil creatures cannot attack caster)", "name" => "Safe Summoning" }
    ]
  },
  {
    name: "Master of Masks",
    key: "master_of_masks",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb craft decipher_script diplomacy disable_device
      disguise escape_artist forgery gather_information hide intimidate jump
      knowledge_arcana knowledge_local knowledge_nobility listen move_silently
      open_lock perform profession search sense_motive sleight_of_hand spot swim tumble use_magic_device
    ],
    prerequisites: "Bluff 8 ranks, Disguise 8 ranks, Perform (act) 8 ranks, Speak 4 languages",
    description: "Theatrical chameleon (4/10 spellcasting) who crafts enchanted Persona Masks (Gladiator, Archmage, High Priest, Assassin, Angel, Demon) to swap class abilities on the fly.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Persona Masks (3 masks) & Mask Specialist", "name" => "Persona Masks (3) & Mask Specialist" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Persona Mask (4th) & Hidden Mask (conceal magical aura)", "name" => "Persona Mask (4th) & Hidden Mask" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Persona Mask (5th) & Quick Change (swift action mask swap)", "name" => "Persona Mask (5th) & Quick Change" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Persona Mask (6th) & Many Faces (Disguise Self at will)", "name" => "Persona Mask (6th) & Many Faces" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Persona Mask (7th) & Mask Mastery (gain abilities of two masks at once)", "name" => "Persona Mask (7th) & Mask Mastery" },
      { "level" => 10, "stat" => "specAbil", "value" => "Persona Mask (8th) & True Master (immune to mind-reading/alignment detection)", "name" => "Persona Mask (8th) & True Master" }
    ]
  },
  {
    name: "Mountebank",
    key: "mountebank",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb diplomacy disguise escape_artist forgery
      gather_information hide jump knowledge_local listen move_silently
      open_lock perform profession search sense_motive sleight_of_hand spot tumble use_magic_device
    ],
    prerequisites: "Any nonlawful alignment, Bluff 8 ranks, Disguise 5 ranks, Sleight of Hand 5 ranks, Deceitful",
    description: "Infernal con artist who trades sliver-promises for supernatural Sideslip teleportation, Alter Ego disguises, Sudden Strike, and Tongue of the Devil.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Alter Ego (1/day) & Tongue of the Devil (+2 Bluff/Diplomacy/Intimidate)", "name" => "Alter Ego (1/day) & Tongue of the Devil" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Sudden Strike +1d6", "name" => "Sudden Strike +1d6" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Sideslip (1/day, immediate Dimension Door 10 ft./level)", "name" => "Sideslip (1/day)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Alter Ego (2/day) & Slippery Mind", "name" => "Alter Ego (2/day) & Slippery Mind" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Sudden Strike +2d6", "name" => "Sudden Strike +2d6" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Sideslip (2/day) & Mask of Lies (Undetectable Alignment)", "name" => "Sideslip (2/day) & Mask of Lies" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Alter Ego (3/day)", "name" => "Alter Ego (3/day)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Sudden Strike +3d6", "name" => "Sudden Strike +3d6" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Sideslip (3/day)", "name" => "Sideslip (3/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Deceptive Attack (feint as swift action)", "name" => "Deceptive Attack" }
    ]
  },
  {
    name: "Psibond Agent",
    key: "psibond_agent",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb concentration craft decipher_script diplomacy
      disable_device disguise escape_artist gather_information hide jump
      knowledge_psionics listen move_silently open_lock profession search
      sense_motive sleight_of_hand spot swim tumble use_psionic_device
    ],
    prerequisites: "Bluff 5 ranks, Gather Information 5 ranks, Sense Motive 5 ranks, Sneak Attack +2d6 (or Sudden Strike +2d6), Wild Talent (or 1+ power point reserve)",
    description: "Telepathic infiltrator who implants invisible psibonds into marks via touch or melee hit to see through their eyes, implant suggestions, and hijack their bodies.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Implant Psibond (1 target) & Sense Link", "name" => "Implant Psibond (1) & Sense Link" },
      { "level" => 2,  "stat" => "specAbil", "value" => "False Sensory Input (impose -4 Spot/Listen/Search on bonded target)", "name" => "False Sensory Input" },
      { "level" => 3,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Implant Psibond (2 targets) & Telepathic Suggestion (1/day)", "name" => "Implant Psibond (2) & Suggestion" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Mind Seed / Recall Agony (2d6 psychic damage to bonded target)", "name" => "Psychic Backlash" },
      { "level" => 6,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Implant Psibond (3 targets) & Dominate Bonded (1/day)", "name" => "Implant Psibond (3) & Dominate" },
      { "level" => 9,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" },
      { "level" => 10, "stat" => "specAbil", "value" => "True Mind Switch / Puppeteer (full body control)", "name" => "Puppeteer" }
    ]
  },
  {
    name: "Spellwarp Sniper",
    key: "spellwarp_sniper",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb concentration craft hide jump knowledge_arcana
      listen move_silently profession sleight_of_hand spellcraft spot swim tumble
    ],
    prerequisites: "Concentration 8 ranks, Spellcraft 8 ranks, Point Blank Shot, Precise Shot, Sneak Attack +1d6 (or Sudden Strike +1d6), ability to cast 3rd-level arcane spells",
    description: "Arcane marksman (5/5 spellcasting) who reshapes area spells (like Fireball and Cone of Cold) into pinpoint Sneak Attack rays with zero Reflex save.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Spellwarp (convert 1st–3rd level area spells into rays) & Sudden Raystrike +1d6", "name" => "Spellwarp (1st–3rd) & Sudden Raystrike +1d6" },
      { "level" => 2, "stat" => "specAbil", "value" => "Precise Shot / Ray Mastery (+1 ray attack & 60 ft. sneak attack range)", "name" => "Ray Mastery (60 ft. Sneak Attack)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Spellwarp (4th level) & Sudden Raystrike +2d6", "name" => "Spellwarp (4th) & Sudden Raystrike +2d6" },
      { "level" => 4, "stat" => "specAbil", "value" => "Piercing Ray (ignore lesser cover/concealment)", "name" => "Piercing Ray" },
      { "level" => 5, "stat" => "specAbil", "value" => "Spellwarp (5th level) & Sudden Raystrike +3d6", "name" => "Spellwarp (5th) & Sudden Raystrike +3d6" }
    ]
  },
  {
    name: "Uncanny Trickster",
    key: "uncanny_trickster",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 8,
    class_skills: %w[
      appraise balance bluff climb craft decipher_script diplomacy disable_device
      disguise escape_artist forgery gather_information hide intimidate jump
      knowledge_local listen move_silently open_lock perform profession search
      sense_motive sleight_of_hand spot swim tumble use_magic_device use_rope
    ],
    prerequisites: "Any four skills at 8 ranks each, any four skill tricks",
    description: "Master of clever exploits (2/3 previous class progression—advancing spellcasting, sneak attack, skirmish, and class features simultaneously!) who gains bonus skill tricks and multiple trick uses per encounter.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Bonus Trick (1st) & Favorite Trick (use chosen skill trick 2/encounter)", "name" => "Bonus Trick (1st) & Favorite Trick" },
      { "level" => 2, "stat" => "specAbil", "value" => "+1 Existing Class Features, Bonus Trick (2nd), & Tricky Luck (reroll skill check 1/day)", "name" => "+1 Existing Class & Tricky Luck" },
      { "level" => 3, "stat" => "specAbil", "value" => "+1 Existing Class Features, Bonus Trick (3rd), & Mastery of Tricks (use two skill tricks per round)", "name" => "+1 Existing Class & Mastery of Tricks" }
    ]
  }
]

CharacterClassSeeder.seed_book("Complete Scoundrel", complete_scoundrel_classes)
