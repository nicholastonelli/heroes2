# db/seeds/character_classes/tome_of_magic.rb
tome_of_magic_classes = [
  {
    name: "Binder",
    key: "binder",
    category: "Base",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft decipher_script diplomacy gather_information
      intimidate knowledge_arcana knowledge_history knowledge_religion
      knowledge_planes profession sense_motive
    ],
    prerequisites: nil,
    description: "Occult pact-maker who draws mystical seals to bind banished vestiges (up to four simultaneously at 20th level), gaining revolving supernatural powers, immunities, and bonus binding feats.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Soul Binding (1 vestige, up to 1st-level) & Pact Augmentation (1 ability)", "name" => "Soul Binding (1 Vestige) & Pact Augmentation" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Suppress Sign (hide physical vestige sign on good pact)", "name" => "Suppress Sign" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Bonus Feat (4th) & Soul Binding (2nd-level vestiges)", "name" => "Bonus Feat (4th)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Pact Augmentation (2 abilities)", "name" => "Pact Augmentation (2)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Soul Guardian (immunity to fear)", "name" => "Soul Guardian (Fear Immunity)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Soul Binding (2 vestiges simultaneously)", "name" => "Soul Binding (2 Vestiges)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Soul Guardian (Slippery Mind)", "name" => "Soul Guardian (Slippery Mind)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Pact Augmentation (3 abilities)", "name" => "Pact Augmentation (3)" },
      { "level" => 11, "stat" => "specAbil", "value" => "Bonus Feat (11th)", "name" => "Bonus Feat (11th)" },
      { "level" => 13, "stat" => "specAbil", "value" => "Soul Guardian (immunity to energy drain and negative levels)", "name" => "Soul Guardian (Energy Drain Immunity)" },
      { "level" => 14, "stat" => "specAbil", "value" => "Soul Binding (3 vestiges simultaneously)", "name" => "Soul Binding (3 Vestiges)" },
      { "level" => 16, "stat" => "specAbil", "value" => "Pact Augmentation (4 abilities)", "name" => "Pact Augmentation (4)" },
      { "level" => 18, "stat" => "specAbil", "value" => "Bonus Feat (18th)", "name" => "Bonus Feat (18th)" },
      { "level" => 19, "stat" => "specAbil", "value" => "Soul Guardian (immunity to mind-affecting spells/abilities)", "name" => "Soul Guardian (Mind-Blank)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Soul Binding (4 vestiges simultaneously) & Pact Augmentation (5 abilities)", "name" => "Soul Binding (4 Vestiges)" }
    ]
  },
  {
    name: "Shadowcaster",
    key: "shadowcaster",
    category: "Base",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft hide knowledge_arcana knowledge_planes
      move_silently profession spellcraft spot
    ],
    prerequisites: nil,
    description: "Wielder of Plane of Shadow mysteries (1st–9th level) whose Apprentice mysteries become spell-like abilities and Initiate mysteries become supernatural abilities, gaining Darkvision, Umbral Sight, and Sustaining Shadow.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Fundamentals of Shadow (at will) & Apprentice Mysteries (cast as arcane spells)", "name" => "Fundamentals & Apprentice Mysteries" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Bonus Metashadow Feat (2nd)", "name" => "Bonus Metashadow Feat (2nd)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Umbral Sight (Darkvision 30 ft.)", "name" => "Umbral Sight (Darkvision 30 ft.)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Sustaining Shadow (eat 1 meal/week)", "name" => "Sustaining Shadow (1/week)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Initiate Mysteries (Apprentice mysteries become Spell-Like Abilities) & Bonus Metashadow Feat", "name" => "Initiate Mysteries & Metashadow Feat" },
      { "level" => 10, "stat" => "specAbil", "value" => "Sustaining Shadow (sleep 1 hour/day)", "name" => "Sustaining Shadow (Sleep)" },
      { "level" => 11, "stat" => "specAbil", "value" => "Umbral Sight (Darkvision 60 ft., see in magical darkness)", "name" => "Umbral Sight (See in Darkness)" },
      { "level" => 13, "stat" => "specAbil", "value" => "Master Mysteries (Apprentice become Supernatural; Initiate become Spell-Like Abilities)", "name" => "Master Mysteries" },
      { "level" => 15, "stat" => "specAbil", "value" => "Sustaining Shadow (no food/water needed)", "name" => "Sustaining Shadow (No Food/Water)" },
      { "level" => 17, "stat" => "specAbil", "value" => "Bonus Metashadow Feat (17th)", "name" => "Bonus Metashadow Feat (17th)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Sustaining Shadow (no need to breathe or sleep)", "name" => "Sustaining Shadow (Breathless)" }
    ]
  },
  {
    name: "Truenamer",
    key: "truenamer",
    category: "Base",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft perform truespeak use_magic_device
    ],
    prerequisites: nil,
    description: "Speaker of the primordial Word of Creation who uses Truespeak checks to speak Utterances from the Lexicons of the Evolving Mind, Crafted Tool, and Perfected Map, culminating in Say My Name and Return.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Known Personal Truename & Lexicon of the Evolving Mind (1st-level utterances)", "name" => "Known Personal Truename & Evolving Mind" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Knowledge Focus (+3 chosen Knowledge skill)", "name" => "Knowledge Focus (3rd)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Lexicon of the Crafted Tool (alter weapons, armor, and items)", "name" => "Lexicon of the Crafted Tool" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Knowledge Focus (+3 Knowledge skill)", "name" => "Knowledge Focus (6th)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Lexicon of the Perfected Map (alter terrain and battlefield areas)", "name" => "Lexicon of the Perfected Map" },
      { "level" => 9,  "stat" => "specAbil", "value" => "See the Named (1/day, Scrying via Truespeak)", "name" => "See the Named (1/day)" },
      { "level" => 13, "stat" => "specAbil", "value" => "Sending (1/day via Truespeak)", "name" => "Sending (1/day)" },
      { "level" => 17, "stat" => "specAbil", "value" => "Speak Unto the Masses (affect multiple creatures of same type)", "name" => "Speak Unto the Masses" },
      { "level" => 20, "stat" => "specAbil", "value" => "Say My Name and Return (1/day, True Resurrection upon speaking own truename)", "name" => "Say My Name and Return" }
    ]
  },
  {
    name: "Anima Mage",
    key: "anima_mage",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft decipher_script intimidate
      knowledge_arcana knowledge_planes profession spellcraft
    ],
    prerequisites: "Intimidate 4 ranks, Knowledge (the planes) 4 ranks, any metamagic feat, ability to cast 2nd-level arcane spells, Soul Binding class feature (bind 2nd-level vestiges)",
    description: "Arcane pact-binder (10/10 arcane spellcasting AND 10/10 soul binding progression) who burns spell slots for Vestige Casting and applies metamagic for free via Vestige Metamagic.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Dual Progression (Arcane Casting + Soul Binding) & Exploit Vestige (+1 bonus spell slot)", "name" => "Dual Progression & Exploit Vestige" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Vestige Awareness (+2 Initiative & +2 saves vs mind-affecting)", "name" => "Vestige Awareness" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Vestige Metamagic (1/day, apply metamagic feat without raising spell level)", "name" => "Vestige Metamagic (1/day)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Vestige Metamagic (2/day)", "name" => "Vestige Metamagic (2/day)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Vestige Metamagic (3/day)", "name" => "Vestige Metamagic (3/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Vestige Casting (1/day, cast any spell as swift action)", "name" => "Vestige Casting" }
    ]
  },
  {
    name: "Knight of the Sacred Seal",
    key: "knight_of_the_sacred_seal",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft diplomacy gather_information handle_animal
      intimidate knowledge_arcana knowledge_history knowledge_planes
      profession ride sense_motive
    ],
    prerequisites: "BAB +4, Knowledge (the planes) 4 ranks, Weapon Focus (any weapon), Soul Binding class feature",
    description: "Martial champion of a Patron Vestige (5/5 soul binding progression) with full BAB and d10 Hit Dice who gains +Cha to AC/saves, instantaneous Vestige Protection, and Vestige Surge.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Patron Vestige & Aligned Strike (bypass alignment DR)", "name" => "Patron Vestige & Aligned Strike" },
      { "level" => 2, "stat" => "specAbil", "value" => "Vestige's Protection (+Cha deflection AC & +Cha saves vs patron vestige opposition)", "name" => "Vestige's Protection" },
      { "level" => 3, "stat" => "specAbil", "value" => "Apotheosis (Outsider type, native, & +2 binding check with patron)", "name" => "Apotheosis" },
      { "level" => 4, "stat" => "specAbil", "value" => "Vestige's Power (bypass 5-round cooldown on patron vestige ability 1/day)", "name" => "Vestige's Power" },
      { "level" => 5, "stat" => "specAbil", "value" => "Vestige Surge (gain extra move or standard action 1/day)", "name" => "Vestige Surge" }
    ]
  },
  {
    name: "Scion of Dantalion",
    key: "scion_of_dantalion",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      bluff concentration craft decipher_script diplomacy gather_information
      intimidate knowledge_arcana knowledge_history knowledge_nobility
      knowledge_planes profession sense_motive
    ],
    prerequisites: "Diplomacy 8 ranks, Knowledge (history) 8 ranks, Knowledge (nobility and royalty) 4 ranks, Soul Binding class feature (ability to bind Dantalion)",
    description: "Telepathic aristocrat-binder (4/5 soul binding progression) pledged to Dantalion the Star Emperor who binds two vestiges at once, reads minds at will, and teleports via Overwhelming Thoughts.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Favored Vestige (Dantalion) & Scholar's Presence (+4 Diplomacy/Knowledge [history/nobility])", "name" => "Favored Vestige & Scholar's Presence" },
      { "level" => 2, "stat" => "specAbil", "value" => "Awe of Dantalion (2/day, sanctuary aura)", "name" => "Awe of Dantalion (2/day)" },
      { "level" => 3, "stat" => "specAbil", "value" => "Read Thoughts (1/round as swift action)", "name" => "Read Thoughts" },
      { "level" => 4, "stat" => "specAbil", "value" => "Thought Travel (2/day, Dimension Door)", "name" => "Thought Travel (2/day)" },
      { "level" => 5, "stat" => "specAbil", "value" => "Overwhelming Thoughts (1/day, daze foes in 30-ft. burst) & Swift Binding", "name" => "Overwhelming Thoughts & Swift Binding" }
    ]
  },
  {
    name: "Tenebrous Apostate",
    key: "tenebrous_apostate",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft diplomacy hide intimidate knowledge_arcana
      knowledge_planes knowledge_religion profession sense_motive spellcraft
    ],
    prerequisites: "Any nongood alignment, Knowledge (religion) 8 ranks, Turn or Rebuke Undead, ability to cast 2nd-level divine spells, Soul Binding class feature (ability to bind Tenebrous)",
    description: "Dark priest of the vestige Tenebrous (4/5 divine spellcasting AND 5/5 soul binding progression) who channels Deeper Darkness, blasts with necrotic energy, and destroys undead or paladins.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Dual Progression (Divine + Binding), Visage of the Dead, & Rebuke Undead Stack", "name" => "Dual Progression & Visage of the Dead" },
      { "level" => 2, "stat" => "specAbil", "value" => "Darkness Domain & Shadow's Mantle (see in magical darkness)", "name" => "Darkness Domain & Shadow's Mantle" },
      { "level" => 3, "stat" => "specAbil", "value" => "Umbral Body (incorporeal form for 1 round/level)", "name" => "Umbral Body" },
      { "level" => 4, "stat" => "specAbil", "value" => "Destroy Void (expend Turn Undead for 1d6/level negative energy burst)", "name" => "Destroy Void" },
      { "level" => 5, "stat" => "specAbil", "value" => "Eternal Servitude (rise as undead servant of Tenebrous upon death)", "name" => "Eternal Servitude" }
    ]
  },
  {
    name: "Witch Slayer",
    key: "witch_slayer",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft gather_information intimidate knowledge_arcana
      knowledge_planes knowledge_religion listen sense_motive spot
    ],
    prerequisites: "BAB +5, Knowledge (the planes) 4 ranks, Sense Motive 4 ranks, Iron Will",
    description: "Anti-binder and witch-hunter with full BAB who detects possessed/bound targets at will, gains Mettle and Slippery Mind, smites spirit-bound foes, and severs vestiges from hosts.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Detect Possession (at will) & Smite Spirit (1/day, +Cha attack, +class level damage)", "name" => "Detect Possession & Smite Spirit (1/day)" },
      { "level" => 2, "stat" => "specAbil", "value" => "Mettle", "name" => "Mettle" },
      { "level" => 3, "stat" => "specAbil", "value" => "Slippery Mind & Smite Spirit (2/day)", "name" => "Slippery Mind & Smite Spirit (2/day)" },
      { "level" => 4, "stat" => "specAbil", "value" => "Momentary Disjunction (1/day, Dispel Magic / sever vestige pact on hit)", "name" => "Momentary Disjunction" },
      { "level" => 5, "stat" => "specAbil", "value" => "Abjure Possession (Dismissal / exorcise possession) & Smite Spirit (3/day)", "name" => "Abjure Possession & Smite Spirit (3/day)" }
    ]
  },
  {
    name: "Child of Night",
    key: "child_of_night",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      bluff concentration craft disguise hide knowledge_arcana
      knowledge_planes move_silently profession sense_motive spellcraft spot
    ],
    prerequisites: "Hide 8 ranks, Knowledge (arcana) 8 ranks, Knowledge (the planes) 4 ranks, Move Silently 8 ranks, ability to cast 2nd-level shadow mysteries",
    description: "Living shadow-creature (9/10 shadowcasting progression) who gains Cloak of Shadows concealment, Cold Resistance, Dancing Shadows mirror images, and transforms into a true Nightshade-like shadow.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Cloak of Shadows (20% concealment in dim light)", "name" => "Cloak of Shadows" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Cold Resistance 10", "name" => "Cold Resistance 10" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Dancing Shadows (Mirror Image 1/day)", "name" => "Dancing Shadows" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Sight Eclipsed (Hide in Plain Sight)", "name" => "Sight Eclipsed (Hide in Plain Sight)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Sustaining Shadow (no food, water, or sleep needed)", "name" => "Sustaining Shadow" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Cold Resistance 20", "name" => "Cold Resistance 20" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Shadow Walk (1/day)", "name" => "Shadow Walk" },
      { "level" => 10, "stat" => "specAbil", "value" => "Night Form (become incorporeal shadow for 10 rounds/day)", "name" => "Night Form" }
    ]
  },
  {
    name: "Master of Shadow",
    key: "master_of_shadow",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft hide knowledge_arcana knowledge_planes
      move_silently profession spellcraft spot
    ],
    prerequisites: "Knowledge (arcana) 8 ranks, Knowledge (the planes) 8 ranks, Spellcraft 8 ranks, Shadow Familiar (or ability to cast Shadow Evocation / Shadow Conjuration)",
    description: "Commander of living shadows (9/10 shadowcasting progression) who binds a powerful Shadow Servant companion, infuses it with shadow essences, and shares sight and shadows.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Shadow Servant (incorporeal shadow elemental companion)", "name" => "Shadow Servant" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Share Shadows (grant concealment to allies) & Shadow Vision", "name" => "Share Shadows & Shadow Vision" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Infuse Servant (grant bonus HD, Strength drain, and shadow powers)", "name" => "Infuse Servant" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Shadow Stride (teleport to Shadow Servant's location)", "name" => "Shadow Stride" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Greater Shadow Servant (Large shadow elemental)", "name" => "Greater Shadow Servant" },
      { "level" => 10, "stat" => "specAbil", "value" => "Army of Shadow (summon multiple shadow elementals simultaneously)", "name" => "Army of Shadow" }
    ]
  },
  {
    name: "Noctumancer",
    key: "noctumancer",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft decipher_script hide knowledge_arcana
      knowledge_planes move_silently profession spellcraft
    ],
    prerequisites: "Knowledge (arcana) 6 ranks, Knowledge (the planes) 6 ranks, Spellcraft 6 ranks, ability to cast 2nd-level arcane spells and 2nd-level shadow mysteries",
    description: "Shadow-arcane theurge who advances both arcane spellcasting and shadowcasting simultaneously at every level (10/10 dual progression), counters spells with shadow magic, and weaves Eldritch Tapestries.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Dual Progression (Arcane Casting + Shadowcasting) & Shadow Counterspell", "name" => "Dual Progression & Shadow Counterspell" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Innate Counterspell (counter spells without readying an action)", "name" => "Innate Counterspell" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Eldritch Tapestry (sacrifice mystery to empower arcane spell or vice versa)", "name" => "Eldritch Tapestry" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Shadow Mastery (+2 CL on shadow spells and mysteries)", "name" => "Shadow Mastery" },
      { "level" => 10, "stat" => "specAbil", "value" => "Mystic Twin (cast an arcane spell and a shadow mystery in the same round)", "name" => "Mystic Twin" }
    ]
  },
  {
    name: "Shadowblade",
    key: "shadowblade",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb hide jump knowledge_arcana knowledge_planes
      listen move_silently spot tumble
    ],
    prerequisites: "BAB +5, Hide 6 ranks, Move Silently 6 ranks, Weapon Focus (any melee weapon), Sneak Attack +1d6 (or Sudden Strike +1d6), ability to cast 1st-level shadow mysteries",
    description: "Shadow-infused skirmisher (3/10 shadowcasting progression) with full BAB who cycles through Unseen, Ephemeral, See in Darkness, and Shadow-Strike weapon stances.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Unseen Weapon (treat target as flat-footed on first melee attack)", "name" => "Unseen Weapon" },
      { "level" => 2,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Ephemeral Weapon (resolve melee attack as touch attack)", "name" => "Ephemeral Weapon" },
      { "level" => 5,  "stat" => "specAbil", "value" => "See in Darkness (see through even magical darkness)", "name" => "See in Darkness" },
      { "level" => 6,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Shadow-Strike (attack foes up to 15 ft. away via shadow)", "name" => "Shadow-Strike" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Sudden Shadow (Dimension Door as swift action after hitting)", "name" => "Sudden Shadow" },
      { "level" => 10, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" }
    ]
  },
  {
    name: "Shadowsmith",
    key: "shadowsmith",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      appraise climb concentration craft hide intimidate jump
      knowledge_arcana knowledge_planes move_silently profession
    ],
    prerequisites: "BAB +5, Craft (armorsmithing or weaponsmithing) 8 ranks, Hide 4 ranks, Knowledge (the planes) 2 ranks",
    description: "Artisan of solid shadow-stuff (5/10 shadowcasting progression) with full BAB who conjures shadow weapons and armor out of thin air and imbues them with magical enhancements.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Shadow Craft (materialize weapons and tools from shadow)", "name" => "Shadow Craft" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Shadow Armor (conjure masterwork shadow armor/shields)", "name" => "Shadow Armor" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Touch of Shadow (+1 enhancement bonus on shadow-crafted gear)", "name" => "Touch of Shadow (+1)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Armor of Shadow (grant shadow armor DR 5/magic)", "name" => "Armor of Shadow" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Touch of Shadow (+2 enhancement bonus)", "name" => "Touch of Shadow (+2)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Widen Shadow (create large structures and bridges of solid shadow)", "name" => "Widen Shadow" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Touch of Shadow (+3 enhancement bonus)", "name" => "Touch of Shadow (+3)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Shadow Arsenal (grant +2 special weapon/armor properties)", "name" => "Shadow Arsenal" }
    ]
  },
  {
    name: "Acolyte of the Ego",
    key: "acolyte_of_the_ego",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      autohypnosis concentration craft intimidate knowledge_arcana
      knowledge_planes profession truespeak
    ],
    prerequisites: "Truespeak 9 ranks, Skill Focus (Truespeak), Known Personal Truename class feature",
    description: "Self-perfection truenamer (5/10 truenaming progression) who speaks inward Cadences to warp their own body—gaining natural armor, fast healing, size shifts, and Outsider apotheosis.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Cadence of the Inward Eye (+2 Truespeak on personal truename) & Cadence of the Iron Flesh (+2 natural armor)", "name" => "Cadence of the Iron Flesh" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Cadence of the Swift Step (+10 ft. speed & +4 Acrobatics)", "name" => "Cadence of the Swift Step" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Cadence of the Living Stone (DR 5/adamantine)", "name" => "Cadence of the Living Stone" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Cadence of the Giant's Form (Enlarge Person / Righteous Might self-buff)", "name" => "Cadence of the Giant's Form" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Cadence of the Unbroken Body (Fast Healing 5)", "name" => "Cadence of the Unbroken Body" },
      { "level" => 10, "stat" => "specAbil", "value" => "True Self (Outsider type, +2 all ability scores, immunity to polymorph)", "name" => "True Self" }
    ]
  },
  {
    name: "Brimstone Speaker",
    key: "brimstone_speaker",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal knowledge_arcana
      knowledge_planes knowledge_religion profession spellcraft truespeak
    ],
    prerequisites: "Any good alignment, Knowledge (religion) 8 ranks, Truespeak 8 ranks, Turn Undead, ability to cast 2nd-level divine spells",
    description: "Prophetic fire-and-brimstone preacher (8/10 divine spellcasting AND 8/10 truenaming progression) who speaks Celestial Words of Power, smites evil with Truespeak, and calls down fiery pillars.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Dual Progression (Divine Casting + Truenaming) & Word of Fire (1d6/2 levels fire ray)", "name" => "Dual Progression & Word of Fire" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Word of Smiting (grant ally +Cha attack & +class level damage)", "name" => "Word of Smiting" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Fire Resistance 10 & Word of Cleansing (remove curses/diseases via Truespeak)", "name" => "Fire Resistance 10 & Word of Cleansing" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Word of Banishment (banish evil outsiders via Truespeak check)", "name" => "Word of Banishment" },
      { "level" => 10, "stat" => "specAbil", "value" => "Pillar of Brimstone (1/day, Flame Strike + blinding radiance)", "name" => "Pillar of Brimstone" }
    ]
  }
]

CharacterClassSeeder.seed_book("Tome of Magic", tome_of_magic_classes)
