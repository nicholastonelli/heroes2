# db/seeds/character_classes/complete_psionic.rb
complete_psionic_classes = [
  {
    name: "Ardent",
    key: "ardent",
    category: "Base",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      autohypnosis concentration craft diplomacy heal
      knowledge_psionics knowledge_religion profession psicraft
    ],
    prerequisites: nil,
    description: "Philosophical Wisdom-based manifester who draws powers from chosen Psionic Mantles (such as Conflict, Creation, Death, Freedom, Life, or Time), gains passive mantle powers, and learns powers based on maximum power point expenditure.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Psionic Mantles (2 primary mantles & mantle granted powers)", "name" => "Psionic Mantles (2 Primary)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Secondary Mantle (1st)", "name" => "Secondary Mantle (1st)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Secondary Mantle (2nd)", "name" => "Secondary Mantle (2nd)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Secondary Mantle (3rd)", "name" => "Secondary Mantle (3rd)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Secondary Mantle (4th)", "name" => "Secondary Mantle (4th)" }
    ]
  },
  {
    name: "Divine Mind",
    key: "divine_mind",
    category: "Base",
    hit_die: 10,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      autohypnosis climb concentration craft jump
      knowledge_psionics knowledge_religion profession psicraft ride swim
    ],
    prerequisites: nil,
    description: "Devout psionic paladin-warden who projects Psychic Auras (Attack, Defense, Perception) to empower allies, manifests 1st- to 4th-level mantle powers, and channels divine grace.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Psychic Aura (+1, 5-ft. radius) & Primary Psionic Mantle", "name" => "Psychic Aura (+1) & Primary Mantle" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Wild Talent (Bonus Feat)", "name" => "Wild Talent" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Divine Grace (+Cha to all saves) & Psychic Aura (10-ft. radius)", "name" => "Divine Grace & Psychic Aura (10 ft.)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "1st-Level Mantle Powers (Wis-based)", "name" => "Mantle Powers (1st–4th)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Secondary Mantle (1st)", "name" => "Secondary Mantle (1st)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Psychic Aura (+2)", "name" => "Psychic Aura (+2)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Psychic Aura (15-ft. radius)", "name" => "Psychic Aura (15 ft.)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Change Mantle Focus (swift action)", "name" => "Change Mantle Focus" },
      { "level" => 12, "stat" => "specAbil", "value" => "Secondary Mantle (2nd) & Psychic Aura (20-ft. radius)", "name" => "Secondary Mantle (2nd) & Aura (20 ft.)" },
      { "level" => 13, "stat" => "specAbil", "value" => "Psychic Aura (+3)", "name" => "Psychic Aura (+3)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Dual Aura (project two psychic auras simultaneously)", "name" => "Dual Aura" },
      { "level" => 16, "stat" => "specAbil", "value" => "Psychic Aura (25-ft. radius)", "name" => "Psychic Aura (25 ft.)" },
      { "level" => 18, "stat" => "specAbil", "value" => "Secondary Mantle (3rd)", "name" => "Secondary Mantle (3rd)" },
      { "level" => 19, "stat" => "specAbil", "value" => "Psychic Aura (+4)", "name" => "Psychic Aura (+4)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Psychic Aura (30-ft. radius)", "name" => "Psychic Aura (30 ft.)" }
    ]
  },
  {
    name: "Lurk",
    key: "lurk",
    category: "Base",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      autohypnosis bluff climb concentration craft decipher_script disable_device
      disguise escape_artist hide jump knowledge_psionics listen move_silently
      open_lock psicraft search sense_motive sleight_of_hand spot swim tumble use_psionic_device
    ],
    prerequisites: nil,
    description: "Psionic stealth operative (1st- to 6th-level Int-based manifesting) who imbues melee and ranged attacks with Lurk Augments (Sneak Attack, Psionic Drain, Stygian Weapon, Ghost Touch, Planar Attack).",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Lurk Augment (3 + Int/day, Sneak Attack +1d6) & Trapfinding", "name" => "Lurk Augment & Trapfinding" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Psionic Sneak Attack +1d6", "name" => "Psionic Sneak Attack +1d6" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Lurk Master (treat effective manifester level as +2 for augments)", "name" => "Lurk Master" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Initiative Boost (+Int to Initiative)", "name" => "Initiative Boost (+Int)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Evasion", "name" => "Evasion" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Psionic Sneak Attack +2d6", "name" => "Psionic Sneak Attack +2d6" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Slippery Mind", "name" => "Slippery Mind" },
      { "level" => 12, "stat" => "specAbil", "value" => "Psionic Sneak Attack +3d6", "name" => "Psionic Sneak Attack +3d6" },
      { "level" => 15, "stat" => "specAbil", "value" => "Hide in Plain Sight", "name" => "Hide in Plain Sight" },
      { "level" => 17, "stat" => "specAbil", "value" => "Psionic Sneak Attack +4d6", "name" => "Psionic Sneak Attack +4d6" },
      { "level" => 20, "stat" => "specAbil", "value" => "Synaptic Disconnect (immune to mind-affecting effects)", "name" => "Synaptic Disconnect" }
    ]
  },
  {
    name: "Anarchic Initiate",
    key: "anarchic_initiate",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      autohypnosis bluff concentration craft escape_artist intimidate
      knowledge_planes knowledge_psionics psicraft sense_motive
    ],
    prerequisites: "Any chaotic alignment, Knowledge (the planes) 8 ranks, Overchannel, ability to manifest 3rd-level psionic powers",
    description: "Limbo-channeled chaos manifester (10/10 manifesting progression) who gains Wild Surge without Psychic Enervation risk, shifts reality via Chaotic Breach, and unlocks Anarchic Grace.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Chaotic Surge (random -1 or +1 to +4 manifester level)", "name" => "Chaotic Surge" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Wild Surge +1 (without Psychic Enervation)", "name" => "Wild Surge +1" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Anarchic Grace (concealment & chaos aura)", "name" => "Anarchic Grace" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Minor Chaotic Breach (1/day, summon chaos beast / warp terrain)", "name" => "Minor Chaotic Breach" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Clarity of Confusion (immune to confusion/insanity)", "name" => "Clarity of Confusion" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Wild Surge +2", "name" => "Wild Surge +2" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Moderate Chaotic Breach (1/day)", "name" => "Moderate Chaotic Breach" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Anarchic Focus (maintain two psionic focuses simultaneously)", "name" => "Anarchic Focus" },
      { "level" => 10, "stat" => "specAbil", "value" => "Wild Surge +3 & Major Chaotic Breach", "name" => "Wild Surge +3 & Major Chaotic Breach" }
    ]
  },
  {
    name: "Ebon Saint",
    key: "ebon_saint",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      autohypnosis bluff climb concentration disguise escape_artist hide
      intimidate jump knowledge_psionics listen move_silently psicraft
      search sense_motive spot swim tumble
    ],
    prerequisites: "Hide 8 ranks, Move Silently 8 ranks, Sense Motive 4 ranks, Combat Expertise, Improved Feint, Sneak Attack +2d6 (or Psychic Strike +1d8), 1+ power point reserve",
    description: "Shadow-mind assassin (2/5 manifesting progression) who steals thoughts, skills, and memories via Dire Strikes and teleports between shadows.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Dire Strike (+1d6 sneak attack / +1d8 psychic strike) & Thought Theft (read target's surface thoughts on strike)", "name" => "Dire Strike & Thought Theft" },
      { "level" => 2, "stat" => "specAbil", "value" => "Shadow Jaunt (Dimension Door between shadows)", "name" => "Shadow Jaunt" },
      { "level" => 3, "stat" => "specAbil", "value" => "Mind Drain (borrow target's skill ranks and languages)", "name" => "Mind Drain" },
      { "level" => 4, "stat" => "specAbil", "value" => "Shadow Shield (concealment in dim light)", "name" => "Shadow Shield" },
      { "level" => 5, "stat" => "specAbil", "value" => "Fade into Shadow (turn invisible/ethereal after strike) & Dire Strike +2d6/+2d8", "name" => "Fade into Shadow & Dire Strike +2" }
    ]
  },
  {
    name: "Ectopic Adept",
    key: "ectopic_adept",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft knowledge_psionics profession psicraft
    ],
    prerequisites: "Craft (sculpting) 8 ranks, Knowledge (psionics) 4 ranks, Psicraft 4 ranks, Boost Construct, Ectopic Form, ability to manifest Astral Construct",
    description: "Master shaper of astral ectoplasm (4/5 manifesting progression) who manifests Astral Constructs as a standard action, grants extra menu abilities, and summons dual constructs.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Ectopic Form (Bonus Feat) & Rapid Creation (manifest Astral Construct as standard action)", "name" => "Ectopic Form & Rapid Creation" },
      { "level" => 2, "stat" => "specAbil", "value" => "Resilient Construct (+2 HP per HD & +2 saves)", "name" => "Resilient Construct" },
      { "level" => 3, "stat" => "specAbil", "value" => "Ectopic Form (Bonus Feat) & Double Menu Choice", "name" => "Ectopic Form & Double Menu Choice" },
      { "level" => 4, "stat" => "specAbil", "value" => "Ectoplasmic Reach (+5 ft. reach for constructs)", "name" => "Ectoplasmic Reach" },
      { "level" => 5, "stat" => "specAbil", "value" => "Dual Construct (manifest two Astral Constructs simultaneously)", "name" => "Dual Construct" }
    ]
  },
  {
    name: "Flayerspawn Psychic",
    key: "flayerspawn_psychic",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      autohypnosis bluff concentration intimidate knowledge_dungeoneering
      knowledge_psionics listen psicraft sense_motive spot
    ],
    prerequisites: "Any non-good alignment, Knowledge (dungeoneering) 4 ranks, Knowledge (psionics) 8 ranks, Illithid Heritage, any other illithid feat, ability to manifest 2nd-level psionic powers",
    description: "Aberrant psion (8/10 manifesting progression) who awakens dormant mind flayer mutations, gaining bonus Illithid Heritage feats, facial tentacles, and a stunning Mind Blast.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Bonus Illithid Heritage Feat (1st)", "name" => "Bonus Illithid Feat (1st)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Tentacle Attack (1d4 natural attack)", "name" => "Tentacle Attack" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Bonus Illithid Heritage Feat (4th)", "name" => "Bonus Illithid Feat (4th)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Mind Blast (1/day, 30-ft. cone stun)", "name" => "Mind Blast (1/day)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Bonus Illithid Heritage Feat (7th)", "name" => "Bonus Illithid Feat (7th)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Improved Tentacles (4 tentacles & Extract brain)", "name" => "Improved Tentacles & Extract" },
      { "level" => 10, "stat" => "specAbil", "value" => "Mind Blast (3/day, 60-ft. cone) & Bonus Illithid Feat (10th)", "name" => "Mind Blast (3/day) & Bonus Feat" }
    ]
  },
  {
    name: "Illumine Soul",
    key: "illumine_soul",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      autohypnosis concentration craft heal knowledge_psionics
      knowledge_religion listen psicraft sense_motive spot
    ],
    prerequisites: "Any good alignment, Knowledge (psionics) 4 ranks, Knowledge (religion) 4 ranks, Mind Blade class feature, Psychic Strike +1d8",
    description: "Radiant undead-hunting soulknife who imbues their mind blade with positive energy, stacks levels for mind blade enhancement and psychic strike, and wards against negative energy.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Improved Mind Blade, Positive Energy Ray (1/day), & Undead Mind (Psychic Strike affects undead)", "name" => "Undead Mind & Positive Energy Ray" },
      { "level" => 2, "stat" => "specAbil", "value" => "Psychic Strike +1d8 & Death Ward (+4 saves vs death/negative energy)", "name" => "Psychic Strike +1d8 & Death Ward" },
      { "level" => 3, "stat" => "specAbil", "value" => "Positive Energy Conduit (+2d6 damage vs undead)", "name" => "Positive Energy Conduit" },
      { "level" => 4, "stat" => "specAbil", "value" => "Positive Energy Ray (2/day) & Soul Shield", "name" => "Positive Energy Ray (2/day) & Soul Shield" },
      { "level" => 5, "stat" => "specAbil", "value" => "Psychic Strike +2d8 & Beacon of Life (immune to energy drain)", "name" => "Psychic Strike +2d8 & Beacon of Life" }
    ]
  },
  {
    name: "Sanctified Mind",
    key: "sanctified_mind",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      autohypnosis concentration craft intimidate knowledge_psionics
      knowledge_religion listen psicraft sense_motive spot
    ],
    prerequisites: "BAB +5, Concentration 8 ranks, Knowledge (psionics) 2 ranks, Iron Will, 1+ power point reserve",
    description: "Psionic-warded templar (5/6 manifesting or spellcasting progression) with full BAB who partitions their mind to shake off compulsions and disrupt psionic foes.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Partitioned Mind (reroll failed Will save vs mind-affecting)", "name" => "Partitioned Mind" },
      { "level" => 2, "stat" => "specAbil", "value" => "Warded Mind (+2/+4 saves vs psionics and mind-affecting)", "name" => "Warded Mind +2" },
      { "level" => 3, "stat" => "specAbil", "value" => "Disrupting Strike (daze manifester/caster on melee hit)", "name" => "Disrupting Strike" },
      { "level" => 4, "stat" => "specAbil", "value" => "Hardened Mind (Mettle)", "name" => "Hardened Mind (Mettle)" },
      { "level" => 5, "stat" => "specAbil", "value" => "Cleansing Strike (Dispel Psionics/Magic on hit)", "name" => "Cleansing Strike" },
      { "level" => 6, "stat" => "specAbil", "value" => "Impervious Mind (immunity to charm and compulsion)", "name" => "Impervious Mind" }
    ]
  },
  {
    name: "Soulbow",
    key: "soulbow",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      autohypnosis climb concentration craft hide jump
      knowledge_psionics listen move_silently profession spot tumble
    ],
    prerequisites: "BAB +4, Autohypnosis 8 ranks, Point Blank Shot, Throw Mind Blade class feature",
    description: "Psionic archer with full BAB who fires infinite Mind Arrows (adding Wisdom to damage), fires in melee without provoking AoOs, and phases arrows through solid cover.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Mind Arrow (1d8, +Wis damage) & Bonus Feat (Archery)", "name" => "Mind Arrow (+Wis Damage) & Bonus Feat" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Mind Arrow Enhancement (+1)", "name" => "Mind Arrow Enhancement (+1)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Close Combat Shot (no AoO firing mind arrows in melee) & Bonus Feat", "name" => "Close Combat Shot & Bonus Feat" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Mind Arrow Enhancement (+2)", "name" => "Mind Arrow Enhancement (+2)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Phase Arrow (1/day, ignore cover/armor) & Bonus Feat", "name" => "Phase Arrow & Bonus Feat" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Mind Arrow Enhancement (+3)", "name" => "Mind Arrow Enhancement (+3)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Bonus Feat (Archery)", "name" => "Bonus Feat (7th)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Mind Arrow Enhancement (+4)", "name" => "Mind Arrow Enhancement (+4)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Bonus Feat (Archery)", "name" => "Bonus Feat (9th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Mind Arrow Enhancement (+5) & Hail of Arrows (1/day)", "name" => "Mind Arrow (+5) & Hail of Arrows" }
    ]
  },
  {
    name: "Storm Disciple",
    key: "storm_disciple",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      autohypnosis climb concentration craft intimidate jump
      knowledge_nature knowledge_psionics psicraft ride swim
    ],
    prerequisites: "BAB +5, Concentration 8 ranks, Knowledge (nature) 2 ranks, Great Fortitude, Psychic Aura class feature",
    description: "Tempest-channeling divine mind (3/5 manifesting progression) with full BAB who charges weapons with lightning, projects a Storm Aura, and calls down thunderbolts.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Storm Aura (+1d6 electricity damage for allies) & Electricity Resistance 5", "name" => "Storm Aura & Electricity Resistance 5" },
      { "level" => 2, "stat" => "specAbil", "value" => "Shocking Weapon (+1d6 electricity damage on melee hits)", "name" => "Shocking Weapon" },
      { "level" => 3, "stat" => "specAbil", "value" => "Call Lightning (1/day) & Electricity Resistance 10", "name" => "Call Lightning & Electricity Resistance 10" },
      { "level" => 4, "stat" => "specAbil", "value" => "Thunderclap (deafening sonic burst)", "name" => "Thunderclap" },
      { "level" => 5, "stat" => "specAbil", "value" => "Storm Lord (Electricity Resistance 20 & Call Lightning Storm 1/day)", "name" => "Storm Lord" }
    ]
  },
  {
    name: "Worldthought Medic",
    key: "worldthought_medic",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      autohypnosis concentration craft diplomacy heal
      knowledge_psionics profession psicraft sense_motive
    ],
    prerequisites: "Concentration 8 ranks, Diplomacy 4 ranks, Heal 8 ranks, Psionic Body, ability to manifest 2nd-level psionic powers",
    description: "Telepathic field surgeon (4/5 manifesting progression) who links party members into a healing Collective Network to distribute hit points, remove conditions, and prevent death remotely.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Collective Healing (100-ft. telepathic network) & Shared Healing", "name" => "Collective Healing & Shared Healing" },
      { "level" => 2, "stat" => "specAbil", "value" => "Cleanse Spirit (remove poison/disease/fatigue across collective)", "name" => "Cleanse Spirit" },
      { "level" => 3, "stat" => "specAbil", "value" => "Ranged Empathic Transfer (manifest touch healing powers through collective)", "name" => "Ranged Empathic Transfer" },
      { "level" => 4, "stat" => "specAbil", "value" => "Share Painless Burden (redistribute hit points across allies)", "name" => "Share Painless Burden" },
      { "level" => 5, "stat" => "specAbil", "value" => "Lifeline (immediately stabilize or Revivify fallen collective member)", "name" => "Lifeline" }
    ]
  },
  {
    name: "Zerth Cenobite",
    key: "zerth_cenobite",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      autohypnosis balance climb concentration craft diplomacy escape_artist
      hide jump knowledge_planes knowledge_psionics listen move_silently
      profession psicraft sense_motive spot swim tumble
    ],
    prerequisites: "Any lawful alignment, BAB +4, Concentration 9 ranks, Knowledge (psionics) 4 ranks, Improved Unarmed Strike, Still Mind, 1+ power point reserve",
    description: "Githzerai chronomancer-monk with independent 1st- to 5th-level psychic warrior powers who manipulates time streams via Temporal Distillation, Precognition, and Timeless Step.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Monk Abilities Stack & Temporal Distillation (gain extra move action 1/day)", "name" => "Monk Stack & Temporal Distillation" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Backslip (1/day reroll failed save or attack)", "name" => "Backslip (1/day)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Precognition (+2 insight AC/saves 1/day)", "name" => "Precognition" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Temporal Distillation (2/day)", "name" => "Temporal Distillation (2/day)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Backslip (2/day) & Timeless Body", "name" => "Backslip (2/day) & Timeless Body" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Precognitive Surge", "name" => "Precognitive Surge" },
      { "level" => 10, "stat" => "specAbil", "value" => "Timeless Step (1/day, Time Hop / Temporal Stasis strike)", "name" => "Timeless Step" }
    ]
  }
]

CharacterClassSeeder.seed_book("Complete Psionic", complete_psionic_classes)
