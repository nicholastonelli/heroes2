# db/seeds/character_classes/magic_of_incarnum.rb
magic_of_incarnum_classes = [
  {
    name: "Incarnate",
    key: "incarnate",
    category: "Base",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft knowledge_arcana knowledge_planes
      knowledge_religion profession spellcraft
    ],
    prerequisites: "Any extreme alignment (Lawful Good, Chaotic Good, Lawful Evil, or Chaotic Evil — must have a neutral component on one axis)",
    description: "Philosophical soul-shaper who molds pure soul energy (essentia) into soulmelds bound to chakras, radiates an alignment-based Incarnum Radiance aura, and expands essentia capacity across all soulmelds.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Aura, Detect Opposition, & Soulmelds (2 melds, 1 essentia)", "name" => "Aura, Detect Opposition & Soulmelds" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Chakra Binds (Crown) & 1 Chakra Bind", "name" => "Chakra Binds (Crown)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Expanded Soulmeld Capacity +1 & Incarnum Radiance (1/day)", "name" => "Expanded Capacity +1 & Incarnum Radiance" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Chakra Binds (Feet, Hands)", "name" => "Chakra Binds (Feet, Hands)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Rapid Meldshaping (1/day, reshape soulmeld in 1 full-round action)", "name" => "Rapid Meldshaping (1/day)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Share Incarnum Radiance", "name" => "Share Incarnum Radiance" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Chakra Binds (Arms, Brow, Shoulders)", "name" => "Chakra Binds (Arms, Brow, Shoulders)" },
      { "level" => 14, "stat" => "specAbil", "value" => "Chakra Binds (Throat, Waist)", "name" => "Chakra Binds (Throat, Waist)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Expanded Soulmeld Capacity +2", "name" => "Expanded Capacity +2" },
      { "level" => 16, "stat" => "specAbil", "value" => "Chakra Binds (Heart)", "name" => "Chakra Binds (Heart)" },
      { "level" => 19, "stat" => "specAbil", "value" => "Chakra Binds (Soul)", "name" => "Chakra Binds (Soul)" },
      { "level" => 20, "stat" => "specAbil", "value" => "True Incarnation (Outsider type, DR 10/alignment, 9 soulmelds, 26 essentia)", "name" => "True Incarnation" }
    ]
  },
  {
    name: "Soulborn",
    key: "soulborn",
    category: "Base",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft handle_animal heal jump
      knowledge_arcana knowledge_planes knowledge_religion profession ride spellcraft swim
    ],
    prerequisites: "Any extreme corner alignment (Lawful Good, Chaotic Good, Lawful Evil, or Chaotic Evil)",
    description: "Holy or unholy incarnum paladin with full BAB and d10 Hit Dice who smites opposed alignments, gains alignment-specific immunities (Incarnum Defense), shapes soulmelds, and empowers melee strikes with Share Incarnum Defense.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Aura & Smite Opposition (1/day, +Cha attack, +class level damage)", "name" => "Aura & Smite Opposition (1/day)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Incarnum Defense (alignment-based immunity to fear/paralysis/exhaustion/compulsion)", "name" => "Incarnum Defense" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Bonus Incarnum Feat (3rd)", "name" => "Bonus Incarnum Feat (3rd)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Soulmelds (1 meld, 1 essentia)", "name" => "Soulmelds (1st)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Smite Opposition (2/day)", "name" => "Smite Opposition (2/day)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Bonus Incarnum Feat (7th)", "name" => "Bonus Incarnum Feat (7th)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Chakra Binds (Crown, Feet, Hands)", "name" => "Chakra Binds (Crown, Feet, Hands)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Share Incarnum Defense (grant defense immunity to allies within 10 ft.)", "name" => "Share Incarnum Defense" },
      { "level" => 10, "stat" => "specAbil", "value" => "Smite Opposition (3/day)", "name" => "Smite Opposition (3/day)" },
      { "level" => 11, "stat" => "specAbil", "value" => "Bonus Incarnum Feat (11th)", "name" => "Bonus Incarnum Feat (11th)" },
      { "level" => 14, "stat" => "specAbil", "value" => "Chakra Binds (Arms, Brow, Shoulders)", "name" => "Chakra Binds (Arms, Brow, Shoulders)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Smite Opposition (4/day)", "name" => "Smite Opposition (4/day)" },
      { "level" => 18, "stat" => "specAbil", "value" => "Chakra Binds (Throat, Waist)", "name" => "Chakra Binds (Throat, Waist)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Smite Opposition (5/day) & Timeless Body", "name" => "Smite Opposition (5/day) & Timeless Body" }
    ]
  },
  {
    name: "Totemist",
    key: "totemist",
    category: "Base",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft handle_animal knowledge_arcana knowledge_nature
      listen profession ride spellcraft spot survival swim
    ],
    prerequisites: nil,
    description: "Primal beast-shaper who binds magical beast soulmelds (such as Girallon Arms, Sphinx Claws, Displacer Mantle, and Behir Gorget) to the unique Totem Chakra for devastating natural attacks.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Wild Empathy, Illiteracy, & Soulmelds (2 melds, 1 essentia)", "name" => "Wild Empathy & Soulmelds" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Totem Chakra Bind (+1 Essentia Capacity on Totem Chakra)", "name" => "Totem Chakra Bind" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Totem's Protection (+4 saves vs magical beasts' supernatural/SLA effects)", "name" => "Totem's Protection" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Chakra Binds (Crown, Feet, Hands)", "name" => "Chakra Binds (Crown, Feet, Hands)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Totem Chakra Bind (+1 additional essentia capacity)", "name" => "Totem Chakra Bind (+1 Capacity)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Rebind Totem Soulmeld (1/day)", "name" => "Rebind Totem Soulmeld (1/day)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Chakra Binds (Arms, Brow, Shoulders)", "name" => "Chakra Binds (Arms, Brow, Shoulders)" },
      { "level" => 11, "stat" => "specAbil", "value" => "Double Bind (Totem Chakra — bind two soulmelds to Totem Chakra)", "name" => "Double Bind (Totem Chakra)" },
      { "level" => 14, "stat" => "specAbil", "value" => "Chakra Binds (Throat, Waist)", "name" => "Chakra Binds (Throat, Waist)" },
      { "level" => 17, "stat" => "specAbil", "value" => "Chakra Binds (Heart)", "name" => "Chakra Binds (Heart)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Totem Embodiment (1/day, double essentia capacity on Totem Chakra)", "name" => "Totem Embodiment" }
    ]
  },
  {
    name: "Incarnum Blade",
    key: "incarnum_blade",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft handle_animal intimidate jump
      knowledge_arcana knowledge_planes ride swim
    ],
    prerequisites: "BAB +5, Concentration 4 ranks, Knowledge (arcana) 2 ranks, Weapon Focus (chosen bladed weapon), ability to shape soulmelds (or any incarnum feat)",
    description: "Soul-blade warrior with full BAB who binds an incarnum spirit directly into their weapon, investing essentia to sharpen critical threats, bypass damage reduction, and unleash soul-reaping strikes.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Blademeld (Crown Chakra — +1/+2/+3 insight attack/damage per essentia)", "name" => "Blademeld (Crown Chakra)" },
      { "level" => 2, "stat" => "specAbil", "value" => "Blademeld (Hands Chakra — +1d6 force damage per essentia & bypass DR)", "name" => "Blademeld (Hands Chakra)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Rebind Blademeld (1/day) & Blademeld (Arms Chakra — +2 crit confirm per essentia)", "name" => "Rebind Blademeld & Arms Chakra" },
      { "level" => 4, "stat" => "specAbil", "value" => "Blademeld (Throat Chakra — deafen/silence targets on hit)", "name" => "Blademeld (Throat Chakra)" },
      { "level" => 5, "stat" => "specAbil", "value" => "Blademeld (Heart Chakra — bestow negative level on critical hit)", "name" => "Blademeld (Heart Chakra)" }
    ]
  },
  {
    name: "Ironsoul Forgemaster",
    key: "ironsoul_forgemaster",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      appraise climb concentration craft intimidate knowledge_arcana
      knowledge_dungeoneering profession spellcraft
    ],
    prerequisites: "Dwarf, BAB +5, Craft (armorsmithing) 8 ranks, Craft (weaponsmithing) 8 ranks, ability to shape soulmelds",
    description: "Dwarven incarnum smith (9/10 meldshaping progression) with full BAB who binds soulmelds to their own forged armor, shields, and weapons for energy resistance, DR, and dazing strikes.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Secrets of the Forge (craft magic arms/armor via meldshaper level)", "name" => "Secrets of the Forge" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Shield Bond (invest essentia into shield for energy resistance 5/essentia)", "name" => "Shield Bond" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Chakra Binds (Arms, Brow, Shoulders)", "name" => "Chakra Binds (Arms, Brow, Shoulders)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Forge Lore (+4 Appraise/Craft & Identify at will on arms/armor)", "name" => "Forge Lore" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Armor Bond (invest essentia into armor for DR 1/adamantine per essentia)", "name" => "Armor Bond" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Chakra Binds (Throat, Waist)", "name" => "Chakra Binds (Throat, Waist)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Weapon Bond (invest essentia into weapon for +1d6 damage per essentia & daze)", "name" => "Weapon Bond" },
      { "level" => 10, "stat" => "specAbil", "value" => "Chakra Binds (Heart)", "name" => "Chakra Binds (Heart)" }
    ]
  },
  {
    name: "Necrocarnate",
    key: "necrocarnate",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft disguise hide intimidate
      knowledge_arcana knowledge_planes knowledge_religion profession spellcraft
    ],
    prerequisites: "Any evil alignment, Knowledge (arcana) 6 ranks, Knowledge (religion) 6 ranks, Necrocarnum Acolyte, ability to shape soulmelds",
    description: "Soul-harvesting defiler (12/13 meldshaping progression) who rips essentia directly from dying corpses, animates necrocarnum zombies, and unlocks all chakras including the Soul Chakra.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Harvest Soul (gain bonus essentia for 24h from freshly slain creatures)", "name" => "Harvest Soul" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Chakra Binds (Crown, Feet, Hands)", "name" => "Chakra Binds (Crown, Feet, Hands)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Necrocarnum Zombie (animate undead empowered with essentia)", "name" => "Necrocarnum Zombie" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Chakra Binds (Arms, Brow, Shoulders)", "name" => "Chakra Binds (Arms, Brow, Shoulders)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Soulshield (invest essentia to absorb lethal damage)", "name" => "Soulshield" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Chakra Binds (Throat, Waist)", "name" => "Chakra Binds (Throat, Waist)" },
      { "level" => 11, "stat" => "specAbil", "value" => "Chakra Binds (Heart)", "name" => "Chakra Binds (Heart)" },
      { "level" => 12, "stat" => "specAbil", "value" => "Essentia Trap (capture soul energy in area)", "name" => "Essentia Trap" },
      { "level" => 13, "stat" => "specAbil", "value" => "Chakra Binds (Soul)", "name" => "Chakra Binds (Soul)" }
    ]
  },
  {
    name: "Sapphire Hierarch",
    key: "sapphire_hierarch",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy gather_information heal intimidate
      knowledge_arcana knowledge_planes knowledge_religion profession sense_motive spellcraft
    ],
    prerequisites: "Any lawful alignment, Knowledge (arcana) 6 ranks, Knowledge (religion) 6 ranks, Law domain, ability to cast 2nd-level divine spells and shape soulmelds",
    description: "Lawful cleric-meldshaper theurge (10/10 divine spellcasting AND 10/10 meldshaping progression) who consults the Sapphire Eidolon, smites chaos, and becomes immune to mind-affecting effects.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Dual Progression (Divine Casting + Meldshaping) & Consultation (Eidolon Commune)", "name" => "Dual Progression & Consultation" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Smite Chaos (1/day + 1/3 levels)", "name" => "Smite Chaos" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Chakra Binds (Crown, Feet, Hands)", "name" => "Chakra Binds (Crown, Feet, Hands)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Sapphire Body (DR/chaotic & immunity to fear/paralysis/poison)", "name" => "Sapphire Body" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Chakra Binds (Arms, Brow, Shoulders)", "name" => "Chakra Binds (Arms, Brow, Shoulders)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Chakra Binds (Throat, Waist)", "name" => "Chakra Binds (Throat, Waist)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Timeless Body & Sapphire Mind (immunity to mind-affecting effects)", "name" => "Timeless Body & Sapphire Mind" }
    ]
  },
  {
    name: "Soulcaster",
    key: "soulcaster",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft decipher_script knowledge_arcana knowledge_planes
      profession spellcraft
    ],
    prerequisites: "Knowledge (arcana) 6 ranks, Spellcraft 6 ranks, ability to cast 2nd-level arcane spells and shape soulmelds",
    description: "Arcane-incarnum theurge (10/10 arcane spellcasting AND 10/10 meldshaping progression) who fuels spells with essentia to boost caster level/DCs and converts spell slots into temporary essentia.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Dual Progression (Arcane Casting + Meldshaping) & Arcane Investment (+1 CL/DC via essentia)", "name" => "Dual Progression & Arcane Investment" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Chakra Binds (Crown, Feet, Hands)", "name" => "Chakra Binds (Crown, Feet, Hands)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Magical Distillation (sacrifice spell slot for temporary essentia)", "name" => "Magical Distillation" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Chakra Binds (Arms, Brow, Shoulders)", "name" => "Chakra Binds (Arms, Brow, Shoulders)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Chakra Binds (Throat, Waist)", "name" => "Chakra Binds (Throat, Waist)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Soulweave (cast spell and reshape soulmeld simultaneously)", "name" => "Soulweave" }
    ]
  },
  {
    name: "Spinemeld Warrior",
    key: "spinemeld_warrior",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft handle_animal intimidate jump
      knowledge_arcana knowledge_planes ride swim
    ],
    prerequisites: "Skarn race, BAB +5, Concentration 4 ranks, Knowledge (arcana) 2 ranks, Two-Weapon Fighting, Weapon Focus (arm spines)",
    description: "Skarn spine-fighter (6/10 meldshaping progression) with full BAB who invests essentia directly into their racial arm spines for enhancement bonuses, keen edges, and spell-rending strikes.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Spine Enhancement (+1/+2/+3/+4/+5 enhancement per essentia invested)", "name" => "Spine Enhancement" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Twin Spine Attack (attack with both arm spines as standard action)", "name" => "Twin Spine Attack" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Chakra Binds (Arms, Hands)", "name" => "Chakra Binds (Arms, Hands)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Keen Spines (double threat range on arm spines)", "name" => "Keen Spines" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Rend (+2d6 + 1.5x Str damage when hitting with both spines)", "name" => "Rend" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Chakra Binds (Shoulders)", "name" => "Chakra Binds (Shoulders)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Arcane/Essentia Sever (dispel magic/soulmelds on critical hit)", "name" => "Essentia Sever" }
    ]
  },
  {
    name: "Totem Rager",
    key: "totem_rager",
    category: "Prestige",
    hit_die: 12,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      climb concentration craft handle_animal intimidate jump
      knowledge_arcana knowledge_nature listen ride spot survival swim
    ],
    prerequisites: "Any nonlawful alignment, BAB +5, Knowledge (nature) 4 ranks, Survival 4 ranks, Rage class feature, Totem Chakra Bind class feature",
    description: "Berserker-totemist (8/10 meldshaping progression) with d12 Hit Dice and full BAB who gains bonus essentia whenever entering a rage, stacks rage progression, and unleashes Cobalt Rage.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Totem Rage (+2 temporary essentia while raging & stack Totem Chakra capacity)", "name" => "Totem Rage (+2 Essentia)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Damage Reduction 1/- (stacks with Barbarian DR)", "name" => "Damage Reduction 1/-" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Extra Rage (+1/day)", "name" => "Extra Rage" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Chakra Binds (Crown, Feet, Hands)", "name" => "Chakra Binds (Crown, Feet, Hands)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Totem Rage (+4 temporary essentia while raging) & Damage Reduction 2/-", "name" => "Totem Rage (+4 Essentia) & DR 2/-" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Chakra Binds (Arms, Brow, Shoulders)", "name" => "Chakra Binds (Arms, Brow, Shoulders)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Damage Reduction 3/-", "name" => "Damage Reduction 3/-" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Totem Rage (+6 temporary essentia while raging)", "name" => "Totem Rage (+6 Essentia)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Chakra Binds (Throat, Waist) & Double Rage Boost", "name" => "Chakra Binds (Throat, Waist)" }
    ]
  },
  {
    name: "Umbral Disciple",
    key: "umbral_disciple",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      balance bluff climb concentration craft diplomacy disguise
      escape_artist hide jump knowledge_arcana knowledge_planes
      listen move_silently profession sense_motive spot swim tumble
    ],
    prerequisites: "Hide 8 ranks, Listen 8 ranks, Move Silently 8 ranks, Spot 8 ranks, ability to shape soulmelds (or any incarnum feat)",
    description: "Shadow-meld assassin who invests essentia into Shadow Mantle for concealment and Hide in Plain Sight, strikes with Soulchilling Strikes, and teleports via Shadow Step.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Sept Knowledge (+2 Hide/Listen/Move Silently/Spot) & Step of the Bodiless (+10 ft. speed per essentia)", "name" => "Sept Knowledge & Step of the Bodiless" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Sneak Attack +1d6", "name" => "Sneak Attack +1d6" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Embrace of Shadow (10% miss chance per essentia & Hide in Plain Sight at 2+ essentia)", "name" => "Embrace of Shadow (Hide in Plain Sight)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Soulchilling Strike (1 Str damage per essentia on melee hit)", "name" => "Soulchilling Strike" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Sneak Attack +2d6", "name" => "Sneak Attack +2d6" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Sight of the Eyeless (Blindsight 10 ft. per essentia)", "name" => "Sight of the Eyeless" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Sneak Attack +3d6", "name" => "Sneak Attack +3d6" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Shadow Step (Dimension Door 10 ft. per essentia as move action)", "name" => "Shadow Step" },
      { "level" => 10, "stat" => "specAbil", "value" => "Kiss of the Shadows (incorporeal form for 1 round per essentia)", "name" => "Kiss of the Shadows" }
    ]
  },
  {
    name: "Witchborn Binder",
    key: "witchborn_binder",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft gather_information heal intimidate
      knowledge_arcana knowledge_planes knowledge_religion listen
      profession sense_motive spellcraft spot
    ],
    prerequisites: "BAB +5, Knowledge (arcana) 4 ranks, Sense Motive 4 ranks, Spellcraft 4 ranks, Mage Slayer, ability to shape soulmelds",
    description: "Incarnum witch-hunter (6/10 meldshaping progression) with full BAB who tracks arcane casters, dispels spells on melee hits, and imprisons spellcasters in Spiritflay shackles.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Meldshield (+1 saves vs arcane spells per essentia) & Witchhunter (+2 Sense Motive/Survival vs casters)", "name" => "Meldshield & Witchhunter" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Dispelling Orb (ranged touch targeted Dispel Magic)", "name" => "Dispelling Orb" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Chakra Binds (Crown, Feet, Hands)", "name" => "Chakra Binds (Crown, Feet, Hands)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Spiritflay (suppress target's spellcasting on melee hit)", "name" => "Spiritflay" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Grim Integument (Spell Resistance 10 + class level + essentia)", "name" => "Grim Integument (SR)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Chakra Binds (Arms, Brow, Shoulders)", "name" => "Chakra Binds (Arms, Brow, Shoulders)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Word of Abrogation (Greater Dispel Magic)", "name" => "Word of Abrogation" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Chakra Binds (Throat, Waist)", "name" => "Chakra Binds (Throat, Waist)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Royal Meld (bind casters in anti-magic incarnum cage)", "name" => "Royal Meld" }
    ]
  }
]

CharacterClassSeeder.seed_book("Magic of Incarnum", magic_of_incarnum_classes)
