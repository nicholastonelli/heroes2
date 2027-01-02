# db/seeds/character_classes/complete_divine.rb
complete_divine_classes = [
  {
    name: "Favored Soul",
    key: "favored_soul",
    category: "Base",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal jump knowledge_arcana profession sense_motive spellcraft
    ],
    prerequisites: nil,
    description: "Chosen mortal vessel of a deity who casts divine spells spontaneously like a sorcerer, gains proficiency and Weapon Focus/Specialization with their deity's favored weapon, energy resistances, wings at 17th level, and damage reduction at 20th level.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Spontaneous Divine Casting (Cha/Wis) & Deity's Weapon Proficiency", "name" => "Spontaneous Divine Casting & Deity Weapon" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Deity's Weapon Focus (Bonus Feat)", "name" => "Deity's Weapon Focus" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Energy Resistance 10 (1st Element)", "name" => "Energy Resistance 10 (1st)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Energy Resistance 10 (2nd Element)", "name" => "Energy Resistance 10 (2nd)" },
      { "level" => 12, "stat" => "specAbil", "value" => "Deity's Weapon Specialization (Bonus Feat)", "name" => "Deity's Weapon Specialization" },
      { "level" => 15, "stat" => "specAbil", "value" => "Energy Resistance 10 (3rd Element)", "name" => "Energy Resistance 10 (3rd)" },
      { "level" => 17, "stat" => "specAbil", "value" => "Wings (Fly 60 ft., good)", "name" => "Wings" },
      { "level" => 20, "stat" => "specAbil", "value" => "Damage Reduction 10/cold iron or silver", "name" => "Damage Reduction 10/cold iron or silver" }
    ]
  },
  {
    name: "Shugenja",
    key: "shugenja",
    category: "Base",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft diplomacy heal knowledge_arcana knowledge_history
      knowledge_nature knowledge_nobility knowledge_religion profession ride spellcraft
    ],
    prerequisites: nil,
    description: "Elemental divine caster who focuses on Air, Earth, Fire, or Water, casts spontaneously from sacred scrolls (ofuda), and senses elemental auras.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Element Focus (Air, Earth, Fire, or Water) & Sense Elements", "name" => "Element Focus & Sense Elements" },
      { "level" => 1, "stat" => "specAbil", "value" => "Spontaneous Divine Casting (Cha-based)", "name" => "Spontaneous Divine Casting" }
    ]
  },
  {
    name: "Spirit Shaman",
    key: "spirit_shaman",
    category: "Base",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft diplomacy handle_animal heal knowledge_geography
      knowledge_history knowledge_local knowledge_nature knowledge_religion
      listen profession ride spellcraft spot survival swim
    ],
    prerequisites: nil,
    description: "Primal mediator with the spirit world who retrieves druid spells daily with a Spirit Guide, chastises spirits, sees invisibility, walks ethereal, and becomes immortal.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Spirit Guide & Wild Empathy", "name" => "Spirit Guide & Wild Empathy" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Chastise Spirits (1d6/level vs spirits)", "name" => "Chastise Spirits" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Detect Spirits", "name" => "Detect Spirits" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Blessing of the Spirits (permanent Protection from Spirits)", "name" => "Blessing of the Spirits" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Follow the Guide (+4 saves vs mind-affecting)", "name" => "Follow the Guide" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Ghost Warrior (strike incorporeal/ethereal foes normally)", "name" => "Ghost Warrior" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Warding of the Spirits (Magic Circle vs Spirits)", "name" => "Warding of the Spirits" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Spirit Form (1/day, Etherealness)", "name" => "Spirit Form (1/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Guide Magic (Spirit Guide concentrates on a spell)", "name" => "Guide Magic" },
      { "level" => 11, "stat" => "specAbil", "value" => "Recall Spirit (1/week, Raise Dead)", "name" => "Recall Spirit" },
      { "level" => 13, "stat" => "specAbil", "value" => "Exorcism", "name" => "Exorcism" },
      { "level" => 15, "stat" => "specAbil", "value" => "Spirit Form (2/day)", "name" => "Spirit Form (2/day)" },
      { "level" => 16, "stat" => "specAbil", "value" => "Weaken Spirits", "name" => "Weaken Spirits" },
      { "level" => 17, "stat" => "specAbil", "value" => "Spirit Journey (1/day, Astral Projection / Plane Shift)", "name" => "Spirit Journey" },
      { "level" => 19, "stat" => "specAbil", "value" => "Favored of the Spirits (negate death/negative levels 1/day)", "name" => "Favored of the Spirits" },
      { "level" => 20, "stat" => "specAbil", "value" => "Spirit Who Walks (Fey type, DR 10/cold iron, Timeless Body)", "name" => "Spirit Who Walks" }
    ]
  },
{
    name: "Black Flame Zealot",
    key: "black_flame_zealot",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance bluff climb concentration craft disable_device disguise escape_artist
      hide intimidate jump knowledge_religion listen move_silently open_lock
      search sense_motive spot swim tumble
    ],
    prerequisites: "Any non-good alignment, Hide 8 ranks, Knowledge (religion) 8 ranks, Move Silently 8 ranks, Exotic Weapon Proficiency (kukri), Iron Will, Sneak Attack +1d6, ability to cast 1st-level divine spells",
    description: "Fanatical divine assassin (5/10 spellcasting) who ignites kukris in unholy black flame, strikes with Sneak Attack, and immolates targets with Immolation.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Death Attack & Zealous Heart (fear immunity)", "name" => "Death Attack & Zealous Heart" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Poison Use", "name" => "Poison Use" },
      { "level" => 3,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Fateful Stride (1/day, Dimension Door)", "name" => "Fateful Stride (1/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Sacred Flame (+1d6 fire/unholy weapon damage)", "name" => "Sacred Flame" },
      { "level" => 6,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Fateful Stride (2/day)", "name" => "Fateful Stride (2/day)" },
      { "level" => 9,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" },
      { "level" => 10, "stat" => "specAbil", "value" => "Unholy Immolation (slain foes burst into ash)", "name" => "Unholy Immolation" }
    ]
  },
  {
    name: "Blighter",
    key: "blighter",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft diplomacy handle_animal heal intimidate knowledge_nature
      listen spellcraft spot survival swim
    ],
    prerequisites: "Any nongood alignment, BAB +4, ex-druid capable of casting 3rd-level druid spells",
    description: "Fallen ex-druid defiler with independent 1st- to 9th-level blight spellcasting powered by Deforestation, Undead Wild Shape, and Contagious Touch.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Deforestation & Blight Spells (1st–9th level)", "name" => "Deforestation & Blight Spells" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Sustenance (no food/water needed)", "name" => "Sustenance" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Undead Wild Shape (1/day)", "name" => "Undead Wild Shape (1/day)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Speak with Dead Animal (1/day)", "name" => "Speak with Dead Animal" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Contagious Touch (1/day, Contagion) & Undead Wild Shape (2/day)", "name" => "Contagious Touch (1/day) & Undead Wild Shape (2/day)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Animate Dead Animal (1/day)", "name" => "Animate Dead Animal" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Undead Wild Shape (3/day, Large)", "name" => "Undead Wild Shape (3/day, Large)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Unbond (sever animal companion/familiar)", "name" => "Unbond" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Contagious Touch (2/day) & Undead Wild Shape (4/day)", "name" => "Contagious Touch (2/day) & Undead Wild Shape (4/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Plague (1/day, area Contagion) & Undead Wild Shape (5/day, Huge)", "name" => "Plague & Undead Wild Shape (5/day)" }
    ]
  },
  {
    name: "Church Inquisitor",
    key: "church_inquisitor",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft diplomacy gather_information intimidate knowledge_arcana
      knowledge_religion profession sense_motive spellcraft
    ],
    prerequisites: "Lawful Good or Lawful Neutral, Knowledge (arcana) 3 ranks, Knowledge (religion) 3 ranks, Spellcraft 3 ranks, Zone of Truth, ability to cast 2nd-level divine spells",
    description: "Ecclesiastical investigator (10/10 divine spellcasting) who gains the Inquisition domain, Detect Evil at will, Pierce Illusion/Disguise, and immunity to charm, compulsion, and possession.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Detect Evil (at will) & Inquisition Domain (+4 dispel checks)", "name" => "Detect Evil & Inquisition Domain" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Immune to Charms", "name" => "Immune to Charms" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Pierce Illusion (automatic save vs illusions)", "name" => "Pierce Illusion" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Pierce Disguise (Spot check vs magical disguise)", "name" => "Pierce Disguise" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Immune to Compulsions", "name" => "Immune to Compulsions" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Force Shapechange (1/day)", "name" => "Force Shapechange (1/day)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Immune to Possession", "name" => "Immune to Possession" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Dispel Evil (1/day)", "name" => "Dispel Evil" },
      { "level" => 10, "stat" => "specAbil", "value" => "Learn the Truth (Discern Lies at will)", "name" => "Learn the Truth" }
    ]
  },
  {
    name: "Consecrated Harrier",
    key: "consecrated_harrier",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      bluff concentration disguise gather_information hide intimidate
      knowledge_religion listen move_silently search sense_motive spot survival
    ],
    prerequisites: "Any lawful alignment, BAB +5, Disguise 5 ranks, Gather Information 5 ranks, Knowledge (religion) 2 ranks, Track",
    description: "Temple bounty hunter with independent 1st- to 4th-level divine spellcasting who marks heretics for escalating attack, damage, and tracking bonuses.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Blessing of Scripture (+2 Bluff/Listen/Sense Motive/Spot/Survival/damage vs target)", "name" => "Blessing of Scripture +2" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Sanctified Sight (+4 Search/Spot vs illusions & See Invisibility)", "name" => "Sanctified Sight" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Dispel Magic (1/day)", "name" => "Dispel Magic (1/day)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Crushing Despair (1/day)", "name" => "Crushing Despair (1/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Blessing of Scripture +4", "name" => "Blessing of Scripture +4" },
      { "level" => 6,  "stat" => "specAbil", "value" => "False Vision (1/day)", "name" => "False Vision" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Implacable Hunt (Locate Creature / Discern Location vs target)", "name" => "Implacable Hunt" },
      { "level" => 10, "stat" => "specAbil", "value" => "Blessing of Scripture +6 & Faultless Hunt", "name" => "Blessing of Scripture +6 & Faultless Hunt" }
    ]
  },
  {
    name: "Contemplative",
    key: "contemplative",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal intimidate knowledge_religion profession sense_motive spellcraft
    ],
    prerequisites: "Knowledge (religion) 13 ranks, ability to cast 1st-level divine spells, must have had direct contact with one's patron deity or an emissary",
    description: "Enlightened mystic (10/10 divine spellcasting) who gains two bonus Deity Domains, immunity to disease and poison, Spell Resistance, and transforms into a native Outsider.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Bonus Domain (1st) & Divine Health (immunity to all diseases)", "name" => "Bonus Domain (1st) & Divine Health" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Slippery Mind", "name" => "Slippery Mind" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Divine Wholeness (heal 4x level HP/day)", "name" => "Divine Wholeness" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Divine Body (immunity to poison)", "name" => "Divine Body" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Bonus Domain (2nd)", "name" => "Bonus Domain (2nd)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Divine Soul (SR 15 + class level)", "name" => "Divine Soul" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Eternal Body (no aging penalties)", "name" => "Eternal Body" },
      { "level" => 10, "stat" => "specAbil", "value" => "Mystic Union (Outsider type, DR 10/magic)", "name" => "Mystic Union" }
    ]
  },
  {
    name: "Divine Crusader",
    key: "divine_crusader",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft diplomacy handle_animal intimidate jump knowledge_religion ride swim
    ],
    prerequisites: "Alignment matching deity, BAB +7, Knowledge (religion) 2 ranks, Weapon Focus (deity's favored weapon)",
    description: "Holy zealot with full BAB and rapid 1st- to 9th-level divine spellcasting drawn exclusively from a single chosen Domain.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Aura & Single-Domain Divine Casting (1st–9th level)", "name" => "Single-Domain Divine Casting" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Electricity Resistance 5", "name" => "Electricity Resistance 5" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Weapon Specialization (Deity's Favored Weapon)", "name" => "Weapon Specialization" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Acid Resistance 5", "name" => "Acid Resistance 5" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Darkvision 60 ft.", "name" => "Darkvision 60 ft." },
      { "level" => 6,  "stat" => "specAbil", "value" => "Electricity Resistance 10", "name" => "Electricity Resistance 10" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Aura of Menace (-2 enemy attack/AC/saves)", "name" => "Aura of Menace" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Acid Resistance 10", "name" => "Acid Resistance 10" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Telepathy (100 ft.)", "name" => "Telepathy (100 ft.)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Perfect Self (Outsider type, DR 10/magic)", "name" => "Perfect Self" }
    ]
  },
  {
    name: "Divine Oracle",
    key: "divine_oracle",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft heal intimidate knowledge_arcana knowledge_religion
      listen profession sense_motive spellcraft
    ],
    prerequisites: "Knowledge (religion) 8 ranks, Skill Focus (Knowledge [religion]), ability to cast at least two divination spells",
    description: "Prophetic seer (10/10 spellcasting) who gains the Oracle domain, Evasion in any armor (Prescient Sense), Uncanny Dodge, and immunity to surprise.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Oracle Domain (+2 CL divinations) & Scry Bonus (+1 DC)", "name" => "Oracle Domain & Scry Bonus" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Prescient Sense (Evasion in any armor)", "name" => "Prescient Sense" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Trap Sense +1", "name" => "Trap Sense +1" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Uncanny Dodge", "name" => "Uncanny Dodge" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Improved Uncanny Dodge & Trap Sense +2", "name" => "Improved Uncanny Dodge & Trap Sense +2" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Superior Scrying", "name" => "Superior Scrying" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Trap Sense +3", "name" => "Trap Sense +3" },
      { "level" => 10, "stat" => "specAbil", "value" => "Immune to Surprise (always act in surprise round)", "name" => "Immune to Surprise" }
    ]
  },
  {
    name: "Entropomancer",
    key: "entropomancer",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft intimidate knowledge_arcana knowledge_planes
      knowledge_religion profession spellcraft
    ],
    prerequisites: "Any nonlawful alignment, Concentration 8 ranks, Knowledge (planes) 8 ranks, Knowledge (religion) 8 ranks, ability to cast 3rd-level divine spells",
    description: "Annihilation channeler (5/10 divine spellcasting) who commands a Shard of Entropy, projects an Entropic Field, and unleashes Black Hole singularities.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Shard of Entropy (1/day, 1d6/level touch attack)", "name" => "Shard of Entropy (1/day)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Entropic Field (20% miss chance vs ranged attacks)", "name" => "Entropic Field" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Entropic Blow (1/day, 2d6 extra damage)", "name" => "Entropic Blow (1/day)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Shard of Entropy (2/day)", "name" => "Shard of Entropy (2/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Negative Energy Resistance 10", "name" => "Negative Energy Resistance 10" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Entropic Blow (2/day)", "name" => "Entropic Blow (2/day)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Shard of Entropy (3/day)", "name" => "Shard of Entropy (3/day)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Control Shard (move action)", "name" => "Control Shard" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Entropic Blow (3/day)", "name" => "Entropic Blow (3/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Black Hole (1/day, Sphere of Annihilation effect)", "name" => "Black Hole" }
    ]
  },
  {
    name: "Evangelist",
    key: "evangelist",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      bluff concentration craft diplomacy gather_information intimidate
      knowledge_arcana knowledge_history knowledge_local knowledge_nobility
      knowledge_religion knowledge_planes listen perform profession sense_motive speak_language
    ],
    prerequisites: "Bluff 5 ranks, Diplomacy 8 ranks, Gather Information 5 ranks, Knowledge (religion) 5 ranks, Perform (oratory) 8 ranks, Sense Motive 5 ranks",
    description: "Charismatic preacher and orator who sways crowds with Great Orator performances (Inspire Dread, Inflame the Righteous, and Convert the Unfaithful).",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Great Orator (Inspire Dread, Inflame the Righteous) & Fast Talk", "name" => "Great Orator & Fast Talk" },
      { "level" => 2, "stat" => "specAbil", "value" => "Divine Tongue (Comprehend Languages / Tongues effect)", "name" => "Divine Tongue" },
      { "level" => 3, "stat" => "specAbil", "value" => "Skill Mastery (Bluff, Diplomacy, Gather Info, Perform, Sense Motive)", "name" => "Skill Mastery" },
      { "level" => 4, "stat" => "specAbil", "value" => "Great Orator (Convert the Unfaithful)", "name" => "Convert the Unfaithful" },
      { "level" => 5, "stat" => "specAbil", "value" => "Leader of the Faithful (Leadership bonus)", "name" => "Leader of the Faithful" }
    ]
  },
  {
    name: "Geomancer",
    key: "geomancer",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      climb concentration craft handle_animal heal knowledge_arcana knowledge_nature
      knowledge_religion listen profession spellcraft spot survival swim
    ],
    prerequisites: "Knowledge (arcana) 6 ranks, Knowledge (nature) 6 ranks, ability to cast 2nd-level arcane spells and 2nd-level divine spells",
    description: "Mystic unifier of arcane and divine magic (10/10 single-tradition progression) who blends casting parameters (Spell Versatility), bonds with terrain ley lines, and undergoes bestial Drifts.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Drift (Stage 1) & Spell Versatility (0-1st level)", "name" => "Drift (Stage 1) & Spell Versatility" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Ley Lines (+1 CL in favored terrain)", "name" => "Ley Lines (+1 CL)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Drift (Stage 2) & Spell Versatility (2nd level)", "name" => "Drift (Stage 2) & Spell Versatility (2nd)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Drift (Stage 3) & Spell Versatility (3rd level)", "name" => "Drift (Stage 3) & Spell Versatility (3rd)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Ley Lines (+2 CL in favored terrain)", "name" => "Ley Lines (+2 CL)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Drift (Stage 4) & Spell Versatility (4th level)", "name" => "Drift (Stage 4) & Spell Versatility (4th)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Drift (Stage 5) & Spell Versatility (5th level)", "name" => "Drift (Stage 5) & Spell Versatility (5th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Ley Lines (+3 CL) & Spell Versatility (All Levels)", "name" => "Ley Lines (+3 CL) & Full Spell Versatility" }
    ]
  },
  {
    name: "Holy Liberator",
    key: "holy_liberator",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration diplomacy escape_artist handle_animal heal knowledge_religion
      profession ride sense_motive
    ],
    prerequisites: "Chaotic Good, BAB +5, Diplomacy 5 ranks, Escape Artist 5 ranks, Iron Will",
    description: "Chaotic champion of freedom with full BAB, independent 1st- to 4th-level divine spellcasting, Aura of Resolve, Smite Evil, Celestial Companion, and Break Enchantment.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Aura of Resolve (immune to charm/compulsion) & Detect Evil", "name" => "Aura of Resolve & Detect Evil" },
      { "level" => 2,  "stat" => "divine_grace", "value" => 1, "name" => "Divine Grace (+Cha to Saves) & Smite Evil (1/day)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Remove Fatigue", "name" => "Remove Fatigue" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Celestial Companion & Turn Undead", "name" => "Celestial Companion & Turn Undead" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Smite Evil (2/day)", "name" => "Smite Evil (2/day)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Break Enchantment (1/week)", "name" => "Break Enchantment" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Smite Evil (3/day)", "name" => "Smite Evil (3/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Timeless Body", "name" => "Timeless Body" }
    ]
  },
  {
    name: "Hospitaler",
    key: "hospitaler",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy handle_animal heal knowledge_religion profession ride
    ],
    prerequisites: "Any nonchaotic alignment, BAB +5, Handle Animal 5 ranks, Ride 5 ranks, Mounted Combat, Ride-By Attack, ability to cast 1st-level divine spells",
    description: "Mounted templar-healer (7/10 divine spellcasting) who blends full BAB and bonus combat feats with Lay on Hands, Remove Disease, and Turn Undead.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Lay on Hands", "name" => "Lay on Hands" },
      { "level" => 2, "stat" => "specAbil", "value" => "Bonus Feat (Mounted/Combat)", "name" => "Bonus Feat (2nd)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Remove Disease (1/week)", "name" => "Remove Disease (1/week)" },
      { "level" => 4, "stat" => "specAbil", "value" => "Turn Undead", "name" => "Turn Undead" },
      { "level" => 5, "stat" => "specAbil", "value" => "Bonus Feat (Mounted/Combat)", "name" => "Bonus Feat (5th)" },
      { "level" => 7, "stat" => "specAbil", "value" => "Remove Disease (2/week)", "name" => "Remove Disease (2/week)" },
      { "level" => 8, "stat" => "specAbil", "value" => "Bonus Feat (Mounted/Combat)", "name" => "Bonus Feat (8th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Remove Disease (3/week)", "name" => "Remove Disease (3/week)" }
    ]
  },
  {
    name: "Pious Templar",
    key: "pious_templar",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft heal jump knowledge_religion profession swim
    ],
    prerequisites: "Alignment matching deity, BAB +5, Knowledge (religion) 4 ranks, True Believer, Weapon Focus (deity's favored weapon)",
    description: "Devout temple guardian with full BAB, Mettle, Smite, Damage Reduction, Weapon Specialization, and independent 1st- to 4th-level paladin/blackguard divine spells.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Mettle & True Believer (+3 save bonus 1/day)", "name" => "Mettle & True Believer" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Smite (1/day)", "name" => "Smite (1/day)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Damage Reduction 1/- & Weapon Specialization", "name" => "DR 1/- & Weapon Specialization" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Bonus Feat", "name" => "Bonus Feat (4th)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Damage Reduction 2/- & Smite (2/day)", "name" => "DR 2/- & Smite (2/day)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Bonus Feat", "name" => "Bonus Feat (8th)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Damage Reduction 3/-", "name" => "Damage Reduction 3/-" },
      { "level" => 10, "stat" => "specAbil", "value" => "Smite (3/day)", "name" => "Smite (3/day)" }
    ]
  },
  {
    name: "Radiant Servant of Pelor",
    key: "radiant_servant_of_pelor",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal knowledge_arcana knowledge_religion
      profession sense_motive spellcraft
    ],
    prerequisites: "Neutral Good, Patron: Pelor, Heal 5 ranks, Knowledge (religion) 9 ranks, Extra Turning, Sun domain, ability to cast 1st-level divine spells",
    description: "Solar high priest (10/10 divine spellcasting) who blasts undead with Extra Greater Turning, auto-empowers and maximizes healing spells, and radiates Divine Health and Aura of Warding.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Extra Greater Turning (3 + Cha/day) & Radiance (double light radius)", "name" => "Extra Greater Turning & Radiance" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Divine Health & Empower Healing (free Empower on Healing domain spells)", "name" => "Divine Health & Empower Healing" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Aura of Warding (+2 morale Will saves to allies)", "name" => "Aura of Warding" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Bonus Domain (Glory or Purification)", "name" => "Bonus Domain" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Maximize Healing (free Maximize on Healing domain spells)", "name" => "Maximize Healing" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Positive Energy Burst (spend 2 turns for 1d6/level AoE)", "name" => "Positive Energy Burst" },
      { "level" => 10, "stat" => "specAbil", "value" => "Supreme Healing (Empower + Maximize Healing domain spells simultaneously)", "name" => "Supreme Healing" }
    ]
  },
  {
    name: "Rainbow Servant",
    key: "rainbow_servant",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy knowledge_arcana knowledge_planes
      knowledge_religion profession sense_motive spellcraft
    ],
    prerequisites: "Any nongood/nonevil alignment (must be Neutral on at least one axis), Knowledge (arcana) 4 ranks, ability to cast 3rd-level arcane spells",
    description: "Couatl-blessed arcanist (10/10 arcane spellcasting) who unlocks the Good, Air, and Law domains, grows feathered wings, detects evil/chaos/law, and adds all cleric spells to their class list.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Extra Domain (Good) & Detect Evil (at will)", "name" => "Good Domain & Detect Evil" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Grow Wings (Fly at land speed, good)", "name" => "Grow Wings" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Extra Domain (Air) & Detect Chaos (at will)", "name" => "Air Domain & Detect Chaos" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Extra Domain (Law) & Detect Law (at will)", "name" => "Law Domain & Detect Law" },
      { "level" => 10, "stat" => "specAbil", "value" => "Cleric Spell Access (learn and cast all cleric spells as arcane spells)", "name" => "Cleric Spell Access" }
    ]
  },
  {
    name: "Sacred Exorcist",
    key: "sacred_exorcist",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal intimidate knowledge_arcana
      knowledge_planes knowledge_religion profession spellcraft
    ],
    prerequisites: "Any good alignment, Knowledge (planes) 10 ranks, Knowledge (religion) 7 ranks, ability to cast Dismissal or Dispel Evil",
    description: "Banisher of possessing spirits and fiends (10/10 spellcasting) who grants Turn Undead to any caster, radiates Consecrated Presence, and wields Holy Aura.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Exorcism, Turn Undead, & Chosen Foe (+1/+2/+3 vs evil outsiders/undead)", "name" => "Exorcism, Turn Undead & Chosen Foe" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Detect Evil (at will) & Resist Possession (+4 sacred bonus)", "name" => "Detect Evil & Resist Possession" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Aura of Courage", "name" => "Aura of Courage" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Consecrated Presence (20-ft. Consecrate aura)", "name" => "Consecrated Presence" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Dispel Evil (1/week)", "name" => "Dispel Evil" },
      { "level" => 10, "stat" => "specAbil", "value" => "Holy Aura (1/day)", "name" => "Holy Aura" }
    ]
  },
  {
    name: "Sacred Fist",
    key: "sacred_fist",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb concentration escape_artist heal jump knowledge_religion
      listen profession spellcraft spot swim tumble
    ],
    prerequisites: "BAB +4, Knowledge (religion) 8 ranks, Combat Casting, Combat Reflexes, Improved Unarmed Strike, Stunning Fist, ability to cast 1st-level divine spells",
    description: "Ascetic divine martial artist (8/10 divine spellcasting) with full BAB, all good saves, monk unarmed/AC/speed progression, Blindsense, and Inner Armor.",
    features: [
      { "level" => 1,  "stat" => "armor_class", "type" => "untyped", "value" => 1, "name" => "AC Bonus +1 & Unarmed Strike Stack" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Combat Reflexes & Blindsense 10 ft.", "name" => "Combat Reflexes & Blindsense" },
      { "level" => 3,  "stat" => "speed", "type" => "enhancement", "value" => 10, "name" => "Fast Movement +10 ft." },
      { "level" => 4,  "stat" => "specAbil", "value" => "Sacred Flame (1/day, add Wis + class level fire/sacred damage)", "name" => "Sacred Flame (1/day)" },
      { "level" => 5,  "stat" => "armor_class", "type" => "untyped", "value" => 1, "name" => "AC Bonus +2" },
      { "level" => 6,  "stat" => "speed", "type" => "enhancement", "value" => 10, "name" => "Fast Movement +20 ft. & No Shadow" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Sacred Flame (2/day)", "name" => "Sacred Flame (2/day)" },
      { "level" => 9,  "stat" => "speed", "type" => "enhancement", "value" => 10, "name" => "Fast Movement +30 ft." },
      { "level" => 10, "stat" => "armor_class", "type" => "untyped", "value" => 1, "name" => "AC Bonus +3 & Inner Armor (+4 sacred AC/saves)" }
    ]
  },
  {
    name: "Seeker of the Misty Isle",
    key: "seeker_of_the_misty_isle",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      balance climb concentration craft diplomacy handle_animal heal hide
      jump knowledge_geography knowledge_nature knowledge_religion listen
      move_silently profession ride search spellcraft spot survival swim use_rope
    ],
    prerequisites: "Elf or Half-Elf, Knowledge (religion) 4 ranks, Survival 8 ranks, ability to cast 2nd-level divine spells",
    description: "Elven planar pilgrim (8/10 divine spellcasting) who unlocks the Travel and Magic domains, Swift Tracker, Surefooted terrain mastery, and Discern Location.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Travel Domain & Surefooted (ignore difficult terrain)", "name" => "Travel Domain & Surefooted" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Swift Tracker", "name" => "Swift Tracker" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Find the Path (1/day)", "name" => "Find the Path" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Magic Domain (use spell trigger/completion items as wizard)", "name" => "Magic Domain" },
      { "level" => 10, "stat" => "specAbil", "value" => "Discern Location (1/day)", "name" => "Discern Location" }
    ]
  },
  {
    name: "Shin Disciple",
    key: "shin_disciple",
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
    prerequisites: "Any lawful alignment, Knowledge (religion) 8 ranks, ability to cast 2nd-level divine spells",
    description: "Monastic divine channeler (5/5 divine spellcasting) who blends monk unarmed combat and Ki Strike with full divine spell progression.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Monk Unarmed Strike & AC Bonus Stack", "name" => "Monk Unarmed & AC Stack" },
      { "level" => 2, "stat" => "specAbil", "value" => "Ki Strike (Magic)", "name" => "Ki Strike (Magic)" },
      { "level" => 4, "stat" => "specAbil", "value" => "Bonus Monk/Divine Feat", "name" => "Bonus Feat" },
      { "level" => 5, "stat" => "specAbil", "value" => "Channel Divinity", "name" => "Channel Divinity" }
    ]
  },
  {
    name: "Ur-Priest",
    key: "ur_priest",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft disguise knowledge_arcana knowledge_planes
      knowledge_religion profession sense_motive spellcraft
    ],
    prerequisites: "Any evil alignment, Bluff 6 ranks, Knowledge (arcana) 5 ranks, Knowledge (planes) 5 ranks, Knowledge (religion) 8 ranks, Spellcraft 8 ranks, Iron Will, Spell Focus (evil)",
    description: "Blasphemous god-thief who siphons divine magic directly from deities without worship, gaining accelerated 1st- to 9th-level cleric spellcasting in just 10 levels.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Accelerated 1st–9th Cleric Spellcasting (Wis-based)", "name" => "Accelerated 1st–9th Divine Casting" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Rebuke Undead", "name" => "Rebuke Undead" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Divine Spell Resistance (SR 15 + class level vs divine spells)", "name" => "Divine Spell Resistance" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Siphon Spell Power (absorb target's spell slot to boost own CL)", "name" => "Siphon Spell Power" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Steal Spell-Like Ability", "name" => "Steal Spell-Like Ability" },
      { "level" => 10, "stat" => "specAbil", "value" => "9th-Level Divine Spells", "name" => "9th-Level Divine Spells" }
    ]
  },
  {
    name: "Void Disciple",
    key: "void_disciple",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft diplomacy heal knowledge_arcana knowledge_nature
      knowledge_religion profession sense_motive spellcraft
    ],
    prerequisites: "Knowledge (arcana) 10 ranks or Knowledge (religion) 10 ranks, Spellcraft 10 ranks, ability to cast 4th-level spells",
    description: "Philosopher of the Void (8/13 spellcasting) who perceives anything across the multiverse with Sense Void, lends feats/skill ranks to allies via Moment of Clarity, and erases foes from memory.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Sense Void (remote clairaudience/clairvoyance anywhere)", "name" => "Sense Void" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Void Release (grant bonus/penalty on d20 rolls)", "name" => "Void Release" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Moment of Clarity (grant any feat or max skill ranks to ally)", "name" => "Moment of Clarity" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Void Suppression (suppress supernatural/spell-like abilities)", "name" => "Void Suppression" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Altered Course (reroll failed save/check)", "name" => "Altered Course" },
      { "level" => 10, "stat" => "specAbil", "value" => "Void Strike (erase target's memory and identity)", "name" => "Void Strike" }
    ]
  },
  {
    name: "Warpriest",
    key: "warpriest",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy handle_animal knowledge_history
      knowledge_religion ride sense_motive spellcraft
    ],
    prerequisites: "BAB +5, Diplomacy 8 ranks, Sense Motive 5 ranks, Combat Casting, Leadership, ability to cast 4th-level divine spells, Glory or Protection domain",
    description: "Armored battle-chaplain (5/10 divine spellcasting) with full BAB who rallies armies with Rallying Cry, Inflame, Mass Cure Light Wounds, Heroes' Feast, and Mass Heal.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Rallying Cry (+1 morale attack, +5 ft. speed) & Turn Undead Stack", "name" => "Rallying Cry & Turn Undead Stack" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Inflame (+2/+4/+6/+8 morale saves vs charm/fear)", "name" => "Inflame" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Mass Cure Light Wounds (1/day)", "name" => "Mass Cure Light Wounds" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Fear Aura (1/day, 20-ft. panic)", "name" => "Fear Aura" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Heroes' Feast (1/day)", "name" => "Heroes' Feast" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Haste (3/day)", "name" => "Haste (3/day)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Mass Heal (1/day)", "name" => "Mass Heal" },
      { "level" => 10, "stat" => "specAbil", "value" => "Implacable Foe (allies fight at 0 to -9 HP without dying)", "name" => "Implacable Foe" }
    ]
  }
]

CharacterClassSeeder.seed_book("Complete Divine", complete_divine_classes)
