# db/seeds/npc_classes.rb
puts "Seeding D&D 3.5e NPC Classes..."

npc_classes = [
  {
    name: "Adept",
    key: "adept",
    category: "NPC",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: [
      "concentration", "craft", "handle_animal", "heal",
      "knowledge_arcana", "knowledge_dungeoneering", "knowledge_history",
      "knowledge_local", "knowledge_nature", "knowledge_religion", "knowledge_planes",
      "profession", "spellcraft", "survival"
    ],
    description: "NPC spellcaster class drawing upon divine magic, gaining a familiar at 2nd level and casting up to 5th-level spells.",
    features: [
      { "level" => 1, "name" => "Divine Spellcasting (0-1st Level)", "description" => "Prepares and casts divine spells from the adept spell list (Wis-based)." },
      { "level" => 2, "name" => "Summon Familiar", "description" => "Gains a familiar as a sorcerer/wizard of the same level." }
    ],
    source_book: "Dungeon Master's Guide"
  },
  {
    name: "Aristocrat",
    key: "aristocrat",
    category: "NPC",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: [
      "appraise", "bluff", "diplomacy", "disguise", "forgery", "gather_information",
      "handle_animal", "intimidate", "knowledge_arcana", "knowledge_dungeoneering",
      "knowledge_history", "knowledge_local", "knowledge_nature", "knowledge_religion",
      "knowledge_planes", "listen", "perform", "ride", "sense_motive", "speak_language",
      "spot", "swim", "survival"
    ],
    description: "NPC noble, officer, or leader proficient with all simple and martial weapons, all armor, and shields.",
    features: [
      { "level" => 1, "name" => "Weapon & Armor Proficiency", "description" => "Proficient with all simple and martial weapons, all types of armor (light, medium, heavy), and shields (except tower shields)." }
    ],
    source_book: "Dungeon Master's Guide"
  },
  {
    name: "Commoner",
    key: "commoner",
    category: "NPC",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: [
      "climb", "craft", "handle_animal", "jump", "listen",
      "profession", "ride", "spot", "swim", "use_rope"
    ],
    description: "Everyday laborers, serfs, and townsfolk proficient with only one simple weapon and no armor or shields.",
    features: [
      { "level" => 1, "name" => "Weapon Proficiency", "description" => "Proficient with one simple weapon; not proficient with armor or shields." }
    ],
    source_book: "Dungeon Master's Guide"
  },
  {
    name: "Expert",
    key: "expert",
    category: "NPC",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: [
      "appraise", "balance", "bluff", "climb", "concentration", "craft",
      "decipher_script", "diplomacy", "disable_device", "disguise", "escape_artist",
      "forgery", "gather_information", "handle_animal", "heal", "hide", "intimidate",
      "jump", "knowledge_arcana", "knowledge_dungeoneering", "knowledge_history",
      "knowledge_local", "knowledge_nature", "knowledge_religion", "knowledge_planes",
      "listen", "move_silently", "open_lock", "perform", "profession", "ride",
      "search", "sense_motive", "sleight_of_hand", "spellcraft", "spot", "survival",
      "swim", "tumble", "use_magic_device", "use_rope"
    ],
    description: "Skilled artisans, sailors, engineers, and specialists who choose any 10 skills as class skills and gain 6 + Int skill points per level.",
    features: [
      { "level" => 1, "name" => "Weapon & Armor Proficiency", "description" => "Proficient with all simple weapons and light armor, but not shields." },
      { "level" => 1, "name" => "Specialized Training", "description" => "Chooses any 10 skills to treat as class skills." }
    ],
    source_book: "Dungeon Master's Guide"
  },
  {
    name: "Warrior",
    key: "warrior",
    category: "NPC",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: [
      "climb", "handle_animal", "intimidate", "jump", "ride", "swim"
    ],
    description: "Rank-and-file guards, soldiers, and ship's marines trained in all weapons, armor, and shields.",
    features: [
      { "level" => 1, "name" => "Weapon & Armor Proficiency", "description" => "Proficient with all simple and martial weapons, all armor, and all shields (including tower shields)." }
    ],
    source_book: "Dungeon Master's Guide"
  }
]

npc_classes.each do |attrs|
  cc = CharacterClass.find_or_initialize_by(key: attrs[:key])
  cc.update!(attrs)
end

puts "NPC Classes seeded! Total CharacterClasses: #{CharacterClass.count}"
