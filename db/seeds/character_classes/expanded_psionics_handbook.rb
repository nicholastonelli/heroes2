# db/seeds/character_classes/expanded_psionics_handbook.rb
expanded_psionics_handbook_classes = [
  {
    name: "Psion",
    key: "psion",
    category: "Base",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft knowledge_arcana knowledge_architecture
      knowledge_dungeoneering knowledge_geography knowledge_history
      knowledge_local knowledge_nature knowledge_nobility
      knowledge_religion knowledge_planes knowledge_psionics profession psicraft
    ],
    prerequisites: nil,
    description: "Intelligence-based psionic manifester who specializes in one of six disciplines (Egoist, Kineticist, Nomad, Seer, Shaper, or Telepath), manifesting up to 9th-level psionic powers and gaining bonus psionic feats every 5 levels.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Psionic Discipline & Bonus Psionic Feat (1st)", "name" => "Psionic Discipline & Bonus Feat (1st)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Bonus Psionic Feat (5th)", "name" => "Bonus Feat (5th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Bonus Psionic Feat (10th)", "name" => "Bonus Feat (10th)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Bonus Psionic Feat (15th)", "name" => "Bonus Feat (15th)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Bonus Psionic Feat (20th)", "name" => "Bonus Feat (20th)" }
    ]
  },
  {
    name: "Psychic Warrior",
    key: "psychic_warrior",
    category: "Base",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      autohypnosis climb concentration jump knowledge_psionics ride search swim
    ],
    prerequisites: nil,
    description: "Wisdom-based martial manifester proficient with all simple/martial weapons, all armor, and shields, manifesting up to 6th-level psychic warrior powers and gaining eight bonus fighter or psionic feats.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Bonus Fighter/Psionic Feat (1st)", "name" => "Bonus Feat (1st)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Bonus Fighter/Psionic Feat (2nd)", "name" => "Bonus Feat (2nd)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Bonus Fighter/Psionic Feat (5th)", "name" => "Bonus Feat (5th)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Bonus Fighter/Psionic Feat (8th)", "name" => "Bonus Feat (8th)" },
      { "level" => 11, "stat" => "specAbil", "value" => "Bonus Fighter/Psionic Feat (11th)", "name" => "Bonus Feat (11th)" },
      { "level" => 14, "stat" => "specAbil", "value" => "Bonus Fighter/Psionic Feat (14th)", "name" => "Bonus Feat (14th)" },
      { "level" => 17, "stat" => "specAbil", "value" => "Bonus Fighter/Psionic Feat (17th)", "name" => "Bonus Feat (17th)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Bonus Fighter/Psionic Feat (20th)", "name" => "Bonus Feat (20th)" }
    ]
  },
  {
    name: "Soulknife",
    key: "soulknife",
    category: "Base",
    hit_die: 10,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      autohypnosis climb concentration craft hide jump
      knowledge_psionics listen move_silently profession spot tumble
    ],
    prerequisites: nil,
    description: "Psionic warrior who materializes a semisolid Mind Blade from pure thought, charges it with Psychic Strike damage (+1d8 to +5d8), throws it, reshapes it into a bastard sword or twin blades, and imbues it with up to +9 enhancement.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Mind Blade, Weapon Focus (Mind Blade), & Wild Talent", "name" => "Mind Blade & Wild Talent" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Throw Mind Blade", "name" => "Throw Mind Blade" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Psychic Strike +1d8", "name" => "Psychic Strike +1d8" },
      { "level" => 4,  "stat" => "specAbil", "value" => "+1 Mind Blade", "name" => "+1 Mind Blade" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Free Draw & Shape Mind Blade (longsword, bastard sword, or two short swords)", "name" => "Free Draw & Shape Mind Blade" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Mind Blade Enhancement (+1) & Speed of Thought (Bonus Feat)", "name" => "Mind Blade Enhancement (+1)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Psychic Strike +2d8", "name" => "Psychic Strike +2d8" },
      { "level" => 8,  "stat" => "specAbil", "value" => "+2 Mind Blade", "name" => "+2 Mind Blade" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Bladewind & Greater Weapon Focus (Mind Blade)", "name" => "Bladewind & Greater Weapon Focus" },
      { "level" => 10, "stat" => "specAbil", "value" => "Mind Blade Enhancement (+2)", "name" => "Mind Blade Enhancement (+2)" },
      { "level" => 11, "stat" => "specAbil", "value" => "Psychic Strike +3d8", "name" => "Psychic Strike +3d8" },
      { "level" => 12, "stat" => "specAbil", "value" => "+3 Mind Blade", "name" => "+3 Mind Blade" },
      { "level" => 13, "stat" => "specAbil", "value" => "Knife to the Soul (convert psychic strike dice into Int/Wis/Cha damage)", "name" => "Knife to the Soul" },
      { "level" => 14, "stat" => "specAbil", "value" => "Mind Blade Enhancement (+3)", "name" => "Mind Blade Enhancement (+3)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Psychic Strike +4d8", "name" => "Psychic Strike +4d8" },
      { "level" => 16, "stat" => "specAbil", "value" => "+4 Mind Blade", "name" => "+4 Mind Blade" },
      { "level" => 17, "stat" => "specAbil", "value" => "Multiple Throw", "name" => "Multiple Throw" },
      { "level" => 18, "stat" => "specAbil", "value" => "Mind Blade Enhancement (+4)", "name" => "Mind Blade Enhancement (+4)" },
      { "level" => 19, "stat" => "specAbil", "value" => "Psychic Strike +5d8", "name" => "Psychic Strike +5d8" },
      { "level" => 20, "stat" => "specAbil", "value" => "+5 Mind Blade", "name" => "+5 Mind Blade" }
    ]
  },
  {
    name: "Wilder",
    key: "wilder",
    category: "Base",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      autohypnosis balance bluff climb concentration craft escape_artist
      intimidate jump knowledge_psionics listen profession psicraft sense_motive spot swim tumble
    ],
    prerequisites: nil,
    description: "Charisma-based emotional psionic manifester who pushes manifester levels beyond normal limits with Wild Surge (+1 to +6) at the risk of Psychic Enervation, gains Elude Touch (+Cha to touch AC), and surges into Surging Euphoria.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Wild Surge +1 & Psychic Enervation", "name" => "Wild Surge +1 & Psychic Enervation" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Elude Touch (+Cha to touch AC)", "name" => "Elude Touch" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Wild Surge +2", "name" => "Wild Surge +2" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Surging Euphoria +1 (+1 morale attack/damage/saves during surge)", "name" => "Surging Euphoria +1" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Volatile Mind (1 PP tax on enemy telepathy powers)", "name" => "Volatile Mind (1 PP)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Wild Surge +3", "name" => "Wild Surge +3" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Volatile Mind (2 PP)", "name" => "Volatile Mind (2 PP)" },
      { "level" => 11, "stat" => "specAbil", "value" => "Wild Surge +4", "name" => "Wild Surge +4" },
      { "level" => 12, "stat" => "specAbil", "value" => "Surging Euphoria +2", "name" => "Surging Euphoria +2" },
      { "level" => 13, "stat" => "specAbil", "value" => "Volatile Mind (3 PP)", "name" => "Volatile Mind (3 PP)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Wild Surge +5", "name" => "Wild Surge +5" },
      { "level" => 17, "stat" => "specAbil", "value" => "Volatile Mind (4 PP)", "name" => "Volatile Mind (4 PP)" },
      { "level" => 19, "stat" => "specAbil", "value" => "Wild Surge +6", "name" => "Wild Surge +6" },
      { "level" => 20, "stat" => "specAbil", "value" => "Surging Euphoria +3", "name" => "Surging Euphoria +3" }
    ]
  },
  {
    name: "Cerebremancer",
    key: "cerebremancer",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft decipher_script knowledge_arcana knowledge_psionics
      profession psicraft sense_motive spellcraft
    ],
    prerequisites: "Knowledge (arcana) 6 ranks, Knowledge (psionics) 6 ranks, ability to cast 2nd-level arcane spells and manifest 2nd-level psionic powers",
    description: "Psionic-arcane theurge who advances both arcane spellcasting and psionic manifesting simultaneously at every single level (10/10 dual progression).",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "+1 Arcane Caster Level & +1 Psionic Manifester Level per Level", "name" => "Dual Arcane & Psionic Progression (10/10)" }
    ]
  },
  {
    name: "Elocater",
    key: "elocater",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      autohypnosis balance climb concentration craft escape_artist gather_information
      hide jump knowledge_psionics listen move_silently open_lock perform
      profession psicraft sense_motive sleight_of_hand spot swim tumble use_psionic_device use_rope
    ],
    prerequisites: "BAB +3, Concentration 8 ranks, Dodge, Mobility, Spring Attack, ability to manifest 1st-level psionic powers",
    description: "Gravity-defying spatial skirmisher (7/10 manifesting progression) who floats perpetually above the ground (Scorn Earth), flanks from any angle, steps through space, and takes an extra turn via Accelerated Action.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Scorn Earth (float 1 ft. above ground) & Sidestep Charge (Bonus Feat)", "name" => "Scorn Earth & Sidestep Charge" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Opportunistic Strike (+2/+4/+6 attack/damage vs damaged foes)", "name" => "Opportunistic Strike +2" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Dimension Step (1/day, Dimension Door 10 ft./level)", "name" => "Dimension Step (1/day)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Flanker (flank from any adjacent square)", "name" => "Flanker" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Transporter (Dimension Door & Plane Shift as known powers)", "name" => "Transporter" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Opportunistic Strike +4", "name" => "Opportunistic Strike +4" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Capricious Step (two 5-ft. steps per round)", "name" => "Capricious Step" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Dimension Spring Attack", "name" => "Dimension Spring Attack" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Accelerated Action (gain extra move or standard action)", "name" => "Accelerated Action" },
      { "level" => 10, "stat" => "specAbil", "value" => "Opportunistic Strike +6", "name" => "Opportunistic Strike +6" }
    ]
  },
  {
    name: "Metamind",
    key: "metamind",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      autohypnosis bluff concentration craft knowledge_psionics psicraft sense_motive
    ],
    prerequisites: "Knowledge (psionics) 8 ranks, Psicraft 4 ranks, Psionic Endowment, ability to manifest 2nd-level psionic powers",
    description: "Psionic energy reservoir specialist (5/10 manifesting progression) who stores bonus power points in Cognizance Psicrystals and achieves unlimited free manifesting for 1 minute via Font of Power.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Free Manifesting (1/day, 1st-level power costs 0 PP)", "name" => "Free Manifesting (1/day, 1st)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Cognizance Psicrystal (5 PP)", "name" => "Cognizance Psicrystal (5 PP)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Free Manifesting (2/day, up to 2nd-level power)", "name" => "Free Manifesting (2/day, 2nd)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Cognizance Psicrystal (7 PP)", "name" => "Cognizance Psicrystal (7 PP)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Free Manifesting (3/day, up to 3rd-level power)", "name" => "Free Manifesting (3/day, 3rd)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Cognizance Psicrystal (9 PP)", "name" => "Cognizance Psicrystal (9 PP)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Free Manifesting (4/day, up to 4th-level power)", "name" => "Free Manifesting (4/day, 4th)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Cognizance Psicrystal (11 PP)", "name" => "Cognizance Psicrystal (11 PP)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Free Manifesting (5/day, up to 5th-level power)", "name" => "Free Manifesting (5/day, 5th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Font of Power (1/day, 1 minute of unlimited PP manifesting)", "name" => "Font of Power" }
    ]
  },
  {
    name: "Psion Uncarnate",
    key: "psion_uncarnate",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      autohypnosis bluff concentration craft hide knowledge_psionics
      move_silently profession psicraft sense_motive
    ],
    prerequisites: "Knowledge (psionics) 8 ranks, Psicraft 8 ranks, Psionic Body, ability to manifest 3rd-level psionic powers",
    description: "Transcendent psion (6/10 manifesting progression) who sheds physical matter step by step—gaining incorporeal touch attacks, telekinetic force, and permanent Incorporeal existence.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Shed Body (1/day, become incorporeal) & Uncarnate Armor (+1 deflection AC)", "name" => "Shed Body (1/day) & Uncarnate Armor" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Matter Agitation (at will) & Assume Equipment", "name" => "Matter Agitation & Assume Equipment" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Shed Body (2/day) & Uncarnate Touch (1d6 incorporeal touch)", "name" => "Shed Body (2/day) & Uncarnate Touch" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Telekinetic Force (1/day)", "name" => "Telekinetic Force" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Shed Body (3/day) & Part the Veil (see ethereal/incorporeal)", "name" => "Shed Body (3/day) & Part the Veil" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Uncarnate Touch (2d6)", "name" => "Uncarnate Touch (2d6)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Shed Body (4/day) & Hide Mind (permanent Nondetection/Mind Blank vs psionics)", "name" => "Shed Body (4/day) & Hide Mind" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Telekinetic Thrust (1/day)", "name" => "Telekinetic Thrust" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Shed Body (5/day) & Uncarnate Touch (3d6)", "name" => "Shed Body (5/day) & Uncarnate Touch (3d6)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Uncarnate (permanently incorporeal creature of pure thought)", "name" => "Uncarnate" }
    ]
  },
  {
    name: "Psionic Fist",
    key: "psionic_fist",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      autohypnosis balance climb concentration craft escape_artist hide
      jump knowledge_psionics listen move_silently profession psicraft sense_motive spot swim tumble
    ],
    prerequisites: "BAB +4, Concentration 9 ranks, Wild Talent (or 1+ power point reserve), Still Mind class feature",
    description: "Psionic monk martial artist with independent 1st- to 5th-level psychic warrior powers who stacks levels for monk unarmed damage/AC/speed and gains bonus psionic feats.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Monk Abilities Stack & Psychic Warrior Powers (1st–5th level)", "name" => "Monk Stack & Psychic Warrior Powers" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Bonus Psionic Feat (5th)", "name" => "Bonus Psionic Feat (5th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Bonus Psionic Feat (10th)", "name" => "Bonus Psionic Feat (10th)" }
    ]
  },
  {
    name: "Pyrokineticist",
    key: "pyrokineticist",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft intimidate jump psicraft
    ],
    prerequisites: "Any chaotic alignment, Concentration 8 ranks, Craft (alchemy) 1 rank, Knowledge (psionics) 2 ranks, 1+ power point reserve, must have set fire to a structure just to watch it burn",
    description: "Psionic fire-channeler who manifests a 15-ft. Fire Lash touch weapon, ignites weapons and body in flames, walks on air, and triggers Conflagration.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Fire Lash (15-ft. ranged touch whip dealing 1d8 fire)", "name" => "Fire Lash" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Hand Afire (+2d6 unarmed fire) & Fire Adaptation (+4 saves vs fire, Fire Resistance 10)", "name" => "Hand Afire & Fire Adaptation" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Bolt of Fire (60-ft. ranged touch ray dealing 1d6/level fire)", "name" => "Bolt of Fire" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Weapon Afire (+2d6 fire damage on any held weapon)", "name" => "Weapon Afire" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Nimbus (4d6 fire aura, +4 Cha, DR 5/magic)", "name" => "Nimbus" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Firewalk (walk on air)", "name" => "Firewalk" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Fear No Fire (+8 saves vs fire, Fire Resistance 20)", "name" => "Fear No Fire" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Greater Weapon Afire (+4d6 fire damage)", "name" => "Greater Weapon Afire" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Heat Death (Fort save or die from internal combustion)", "name" => "Heat Death" },
      { "level" => 10, "stat" => "specAbil", "value" => "Conflagration (30-ft. burst dealing 15d6 fire + Heat Death)", "name" => "Conflagration" }
    ]
  },
  {
    name: "Slayer",
    key: "slayer",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      bluff concentration knowledge_dungeoneering listen psicraft sense_motive spot survival
    ],
    prerequisites: "BAB +4, Knowledge (dungeoneering) 4 ranks, Track, 1+ power point reserve, must have killed an illithid (mind flayer) single-handedly",
    description: "Illithid-hunting psionic warrior (9/10 manifesting progression) with full BAB who gains Favored Enemy bonuses against mind flayers, Brain Nausea, Lucid Buffer, and Cerebral Blind (permanent Mind Blank).",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Favored Enemy (Illithid) +2 & Enemy Sense (60 ft. illithid detection)", "name" => "Favored Enemy +2 & Enemy Sense" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Brain Nausea (Will save or illithid cannot eat your brain)", "name" => "Brain Nausea" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Lucid Buffer (+4 saves vs compulsions and mind-affecting)", "name" => "Lucid Buffer" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Favored Enemy (Illithid) +4", "name" => "Favored Enemy +4" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Cerebral Blind (permanent Mind Blank vs divinations and clairsentience)", "name" => "Cerebral Blind" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Favored Enemy (Illithid) +6", "name" => "Favored Enemy +6" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Breach Power Resistance (-2 target PR per melee hit)", "name" => "Breach Power Resistance" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Cerebral Immunity (total immunity to all mind-affecting powers/spells)", "name" => "Cerebral Immunity" },
      { "level" => 10, "stat" => "specAbil", "value" => "Favored Enemy (Illithid) +8 & Blast Feedback (reflect mind blasts)", "name" => "Favored Enemy +8 & Blast Feedback" }
    ]
  },
  {
    name: "Thrallherd",
    key: "thrallherd",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      autohypnosis bluff concentration craft diplomacy knowledge_psionics psicraft sense_motive
    ],
    prerequisites: "Any non-good alignment, Diplomacy 4 ranks, Knowledge (psionics) 8 ranks, Inquisitor, ability to manifest Mindlink",
    description: "Telepathic cult leader (8/10 manifesting progression) who attracts fanatical Thralls and Believers automatically, manifests Charm/Dominate at reduced PP cost, and binds two permanent Thralls at 10th level.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Thrallherd (attract primary Thrall + Believers, replaces Leadership)", "name" => "Thrallherd" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Alluring (+2 Cha checks/skills) & Psionic Charm (-2 PP cost)", "name" => "Alluring & Psionic Charm" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Empathic Connection (Mindlink/Empathy at reduced cost)", "name" => "Empathic Connection" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Psionic Dominate (-2 PP cost)", "name" => "Psionic Dominate" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Mind Control (charm/dominate targets get no extra save for opposed nature)", "name" => "Mind Control" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Greater Dominate (dominate creatures of any type)", "name" => "Greater Dominate" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Superior Dominate (dominate as standard action)", "name" => "Superior Dominate" },
      { "level" => 10, "stat" => "specAbil", "value" => "Twofold Master (attract two full Thralls simultaneously)", "name" => "Twofold Master" }
    ]
  }
]

CharacterClassSeeder.seed_book("Expanded Psionics Handbook", expanded_psionics_handbook_classes)
