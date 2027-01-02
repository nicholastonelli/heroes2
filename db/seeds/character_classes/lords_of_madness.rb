# db/seeds/character_classes/lords_of_madness.rb
lords_of_madness_classes = [
  {
    name: "Abolisher",
    key: "abolisher",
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
      ride spellcraft spot survival swim
    ],
    prerequisites: "Any neutral alignment (NG, LN, N, CN, NE), BAB +5, Knowledge (dungeoneering) 4 ranks, Knowledge (nature) 8 ranks, Survival 5 ranks, Track, Wild Empathy class feature",
    description: "Aberration-hunting nature warden (8/10 divine spellcasting) who stacks levels for Wild Shape, tracks unnatural monsters with Favored Enemy (Aberrations), and wards against alien mind-control and reality warps.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Detect Aberration (at will), Favored Enemy (Aberrations) +2, & Wild Shape Stack", "name" => "Detect Aberration, Favored Enemy +2 & Wild Shape" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Bane of the Unnatural (natural weapons/animal companion bypass aberration DR)", "name" => "Bane of the Unnatural" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Ward Against Madness (+4 saves vs aberration SLAs/supernatural abilities)", "name" => "Ward Against Madness" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Favored Enemy (Aberrations) +4", "name" => "Favored Enemy (Aberrations) +4" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Dismissal (1/day vs extraplanar aberrations)", "name" => "Dismissal (1/day)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Favored Enemy (Aberrations) +6", "name" => "Favored Enemy (Aberrations) +6" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Repel Aberration (1/day, Antilife Shell vs aberrations)", "name" => "Repel Aberration" },
      { "level" => 10, "stat" => "specAbil", "value" => "Favored Enemy (Aberrations) +8 & Banishment (1/day)", "name" => "Favored Enemy +8 & Banishment" }
    ]
  },
  {
    name: "Beholder Mage",
    key: "beholder_mage",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft hide knowledge_arcana knowledge_dungeoneering
      listen profession search spellcraft spot
    ],
    prerequisites: "Aberration type (true beholder), Concentration 8 ranks, Knowledge (arcana) 8 ranks, Spellcraft 8 ranks, must put out central antimagic eye",
    description: "True beholder archmage that sacrifices its central antimagic cone to channel rapid 1st- to 9th-level wizard spellcasting through its ten eyestalks—casting multiple spells per round as free actions.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Eyestalk Spellcasting (cast 1st–9th level spells via eyestalks) & Loss of Central Eye", "name" => "Eyestalk Spellcasting (1st–9th)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Double Spell (cast 2 spells per round via separate eyestalks)", "name" => "Double Spell (2/round)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Triple Spell (cast 3 spells per round via separate eyestalks)", "name" => "Triple Spell (3/round)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Quadruple Spell (cast 4 spells per round via separate eyestalks)", "name" => "Quadruple Spell (4/round)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Quintuple Spell (cast 5 spells per round via separate eyestalks)", "name" => "Quintuple Spell (5/round)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Supreme Eyestalk Mastery (cast up to 10 spells per round — one per eyestalk)", "name" => "Supreme Eyestalk Mastery" }
    ]
  },
  {
    name: "Darkrunner",
    key: "darkrunner",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance climb craft disable_device escape_artist hide
      jump knowledge_dungeoneering knowledge_geography listen move_silently
      open_lock profession search spot survival swim tumble use_rope
    ],
    prerequisites: "BAB +4, Climb 5 ranks, Escape Artist 5 ranks, Knowledge (dungeoneering) 8 ranks, Survival 5 ranks, Darkvision (or Blind-Fight)",
    description: "Underdark pathfinder and spelunker who squeezes through tight crevices effortlessly, navigates subterranean labyrinths without getting lost, senses vibrations, and evades cavern hazards.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Cave Sense (+2 Knowledge [dungeoneering]/Search/Survival) & Squeezing Mastery", "name" => "Cave Sense & Squeezing Mastery" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Improved Darkvision (+30 ft.) & Tunnel Runner (+10 ft. speed underground)", "name" => "Improved Darkvision & Tunnel Runner" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Evasion & Direction Sense (never lost underground)", "name" => "Evasion & Direction Sense" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Tremorsense 30 ft.", "name" => "Tremorsense 30 ft." },
      { "level" => 6,  "stat" => "specAbil", "value" => "Stonecunning (+4 Search vs stonework) & Swift Climber (full climb speed)", "name" => "Stonecunning & Swift Climber" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Subterranean Camouflage (+4 Hide/Move Silently underground)", "name" => "Subterranean Camouflage" },
      { "level" => 10, "stat" => "specAbil", "value" => "Shadow-Tunnel Stride (Dimension Door between underground caverns)", "name" => "Shadow-Tunnel Stride" }
    ]
  },
  {
    name: "Fleshwarper",
    key: "fleshwarper",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft heal knowledge_arcana knowledge_dungeoneering
      knowledge_nature profession spellcraft
    ],
    prerequisites: "Heal 8 ranks, Knowledge (arcana) 4 ranks, Knowledge (dungeoneering) 4 ranks, Graft Flesh, Summon Familiar (or Animal Companion), ability to cast 3rd-level spells",
    description: "Aberrant biomancer (9/10 arcane or divine spellcasting) who grafts monstrous aberration/illithid/beholder limbs onto themselves and allies while mutating their familiar into an Aberrant Companion.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Graft Mastery (graft any type of monster graft) & Aberrant Familiar", "name" => "Graft Mastery & Aberrant Familiar" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Secret of the Flesh (1st — grant bonus natural armor/tentacles to familiar)", "name" => "Secret of the Flesh (1st)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Elder Graft (+2 DC/saves on implanted grafts & ignore charisma/wisdom penalties)", "name" => "Elder Graft" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Secret of the Flesh (2nd — grant aberration traits to familiar)", "name" => "Secret of the Flesh (2nd)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Half-Cost Grafting (halve XP/GP cost to craft grafts)", "name" => "Half-Cost Grafting" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Secret of the Flesh (3rd)", "name" => "Secret of the Flesh (3rd)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Aberrant Apotheosis (Aberration type, Darkvision 60 ft., immunity to critical hits/polymorph)", "name" => "Aberrant Apotheosis" }
    ]
  },
  {
    name: "Keeper of the Cerulean Sign",
    key: "keeper_of_the_cerulean_sign",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      bluff concentration craft decipher_script diplomacy gather_information
      hide knowledge_arcana knowledge_dungeoneering knowledge_history
      knowledge_planes listen move_silently profession search sense_motive
      spellcraft spot
    ],
    prerequisites: "Any non-evil alignment, BAB +4, Knowledge (dungeoneering) 5 ranks, Sense Motive 4 ranks, Aberration Banemagic (or Darkstalker / Iron Will)",
    description: "Secret-society aberration slayer (8/10 arcane or divine spellcasting) bearing the mystic Cerulean Sign who banishes Far Realm horrors, detects aberrant infiltrators, and shatters alien illusions.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Cerulean Sign (+2 CL/DC vs aberrations) & Detect Aberration (at will)", "name" => "Cerulean Sign & Detect Aberration" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Aberration Bane (+1d6/+2d6 damage vs aberrations)", "name" => "Aberration Bane (+1d6)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Shield of the Sign (+4 saves vs aberration mind-affecting & transmutation)", "name" => "Shield of the Sign" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Cerulean Light (30-ft. aura revealing shapechanged/invisible aberrations)", "name" => "Cerulean Light" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Aberration Bane (+2d6 damage vs aberrations)", "name" => "Aberration Bane (+2d6)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Dismissal / Banishment (1/day vs extraplanar aberrations)", "name" => "Dismissal / Banishment" },
      { "level" => 10, "stat" => "specAbil", "value" => "Seal the Breach (Dimensional Lock & instant banishment wave)", "name" => "Seal the Breach" }
    ]
  },
  {
    name: "Topaz Guardian",
    key: "topaz_guardian",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft diplomacy heal intimidate jump
      knowledge_dungeoneering knowledge_religion ride sense_motive spot swim
    ],
    prerequisites: "Any good alignment, BAB +6, Knowledge (dungeoneering) 4 ranks, Sense Motive 4 ranks, Iron Will, Power Attack",
    description: "Psionic-crystalline paladin-guardian with full BAB and d10 Hit Dice who wields a consecrated Topaz Gem to smite aberrations, project an anti-psi/mind-shielding aura, and petrify alien horrors.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Topaz Gem Bond, Detect Aberration, & Smite Aberration (1/day)", "name" => "Topaz Gem Bond & Smite Aberration" },
      { "level" => 2, "stat" => "specAbil", "value" => "Topaz Shield (+4 sacred saves vs mind-affecting & psionics)", "name" => "Topaz Shield" },
      { "level" => 3, "stat" => "specAbil", "value" => "Crystalline Radiance (dispel darkness/illusions & Smite Aberration 2/day)", "name" => "Crystalline Radiance" },
      { "level" => 4, "stat" => "specAbil", "value" => "Null-Mind Aura (10-ft. Mind Blank aura for allies)", "name" => "Null-Mind Aura" },
      { "level" => 5, "stat" => "specAbil", "value" => "Topaz Prison (1/day, Flesh to Stone / Temporal Stasis crystal trap) & Smite Aberration 3/day", "name" => "Topaz Prison" }
    ]
  }
]

CharacterClassSeeder.seed_book("Lords of Madness", lords_of_madness_classes)
