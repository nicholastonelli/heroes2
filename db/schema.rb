# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2027_01_02_032156) do
  create_table "character_assets", force: :cascade do |t|
    t.string "category", default: "Goods", null: false
    t.integer "character_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.text "notes"
    t.integer "quantity", default: 1, null: false
    t.decimal "unit_value", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "unit_weight_lbs", precision: 10, scale: 2, default: "0.0"
    t.datetime "updated_at", null: false
    t.integer "vehicle_id"
    t.index ["character_id"], name: "index_character_assets_on_character_id"
    t.index ["vehicle_id"], name: "index_character_assets_on_vehicle_id"
  end

  create_table "character_class_levels", force: :cascade do |t|
    t.integer "character_class_id", null: false
    t.json "choices", default: [], null: false
    t.datetime "created_at", null: false
    t.integer "level", default: 1, null: false
    t.string "notes"
    t.integer "owner_id", null: false
    t.string "owner_type", null: false
    t.datetime "updated_at", null: false
    t.index ["character_class_id"], name: "index_character_class_levels_on_character_class_id"
    t.index ["owner_type", "owner_id", "character_class_id"], name: "index_char_class_levels_on_owner_and_class", unique: true
    t.index ["owner_type", "owner_id"], name: "index_character_class_levels_on_owner"
  end

  create_table "character_classes", force: :cascade do |t|
    t.string "bab_progression", default: "three_quarters", null: false
    t.string "category", default: "Base", null: false
    t.json "class_skills", default: [], null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.json "features", default: [], null: false
    t.string "fort_progression", default: "poor", null: false
    t.integer "hit_die", default: 8, null: false
    t.string "key", null: false
    t.string "name", null: false
    t.string "prerequisites"
    t.string "ref_progression", default: "poor", null: false
    t.integer "skill_points_per_level", default: 2, null: false
    t.string "source_book", default: "Player's Handbook", null: false
    t.datetime "updated_at", null: false
    t.string "will_progression", default: "poor", null: false
    t.index ["key"], name: "index_character_classes_on_key", unique: true
    t.index ["name"], name: "index_character_classes_on_name", unique: true
    t.index ["source_book"], name: "index_character_classes_on_source_book"
  end

  create_table "character_feats", force: :cascade do |t|
    t.integer "character_id", null: false
    t.datetime "created_at", null: false
    t.integer "feat_id", null: false
    t.string "notes"
    t.datetime "updated_at", null: false
    t.index ["character_id", "feat_id", "notes"], name: "index_character_feats_on_character_id_feat_id_and_notes", unique: true
    t.index ["character_id"], name: "index_character_feats_on_character_id"
    t.index ["feat_id"], name: "index_character_feats_on_feat_id"
  end

  create_table "character_item_special_abilities", force: :cascade do |t|
    t.integer "character_item_id", null: false
    t.datetime "created_at", null: false
    t.integer "special_ability_id", null: false
    t.datetime "updated_at", null: false
    t.index ["character_item_id", "special_ability_id"], name: "idx_char_item_special_abilities_unique", unique: true
    t.index ["character_item_id"], name: "index_character_item_special_abilities_on_character_item_id"
    t.index ["special_ability_id"], name: "index_character_item_special_abilities_on_special_ability_id"
  end

  create_table "character_items", force: :cascade do |t|
    t.integer "character_id", null: false
    t.integer "charges"
    t.decimal "cost", precision: 10, scale: 2
    t.datetime "created_at", null: false
    t.json "custom_modifiers", default: []
    t.string "custom_name"
    t.integer "item_id", null: false
    t.text "notes"
    t.integer "quantity"
    t.datetime "updated_at", null: false
    t.index ["character_id"], name: "index_character_items_on_character_id"
    t.index ["item_id"], name: "index_character_items_on_item_id"
  end

  create_table "character_slots", force: :cascade do |t|
    t.integer "character_id", null: false
    t.integer "character_item_id"
    t.datetime "created_at", null: false
    t.integer "slot_type_id", null: false
    t.datetime "updated_at", null: false
    t.index ["character_id", "slot_type_id"], name: "index_character_slots_on_character_id_and_slot_type_id", unique: true
    t.index ["character_id"], name: "index_character_slots_on_character_id"
    t.index ["character_item_id"], name: "index_character_slots_on_character_item_id", unique: true, where: "character_item_id IS NOT NULL"
    t.index ["slot_type_id"], name: "index_character_slots_on_slot_type_id"
  end

  create_table "characters", force: :cascade do |t|
    t.integer "bab"
    t.integer "charisma"
    t.integer "constitution"
    t.datetime "created_at", null: false
    t.integer "dexterity"
    t.integer "fortitude", default: 0, null: false
    t.decimal "gold", precision: 10, scale: 2, default: "0.0", null: false
    t.integer "health"
    t.integer "intelligence"
    t.integer "level"
    t.string "name"
    t.integer "race_id"
    t.integer "reflex", default: 0, null: false
    t.json "skill_ranks", default: {}, null: false
    t.integer "strength"
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.integer "will", default: 0, null: false
    t.integer "wisdom"
    t.index ["race_id"], name: "index_characters_on_race_id"
    t.index ["user_id"], name: "index_characters_on_user_id"
  end

  create_table "feats", force: :cascade do |t|
    t.string "category", default: "General", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "key"
    t.json "modifiers", default: [], null: false
    t.string "name", null: false
    t.string "prerequisites"
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_feats_on_name", unique: true
  end

  create_table "items", force: :cascade do |t|
    t.json "base_modifiers", default: [], null: false
    t.decimal "cost", precision: 10, scale: 2, default: "0.0", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name"
    t.string "slot_category"
    t.datetime "updated_at", null: false
  end

  create_table "loadout_slots", force: :cascade do |t|
    t.integer "character_item_id"
    t.datetime "created_at", null: false
    t.integer "loadout_id", null: false
    t.integer "slot_type_id", null: false
    t.datetime "updated_at", null: false
    t.index ["character_item_id"], name: "index_loadout_slots_on_character_item_id"
    t.index ["loadout_id", "character_item_id"], name: "index_loadout_slots_on_loadout_id_and_character_item_id", unique: true, where: "character_item_id IS NOT NULL"
    t.index ["loadout_id", "slot_type_id"], name: "index_loadout_slots_on_loadout_id_and_slot_type_id", unique: true
    t.index ["loadout_id"], name: "index_loadout_slots_on_loadout_id"
    t.index ["slot_type_id"], name: "index_loadout_slots_on_slot_type_id"
  end

  create_table "loadouts", force: :cascade do |t|
    t.integer "character_id", null: false
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["character_id"], name: "index_loadouts_on_character_id"
  end

  create_table "npcs", force: :cascade do |t|
    t.integer "armor_class", default: 12, null: false
    t.string "assignment_status", default: "Aboard Ship"
    t.string "attack_bonus", default: "+1"
    t.string "category", default: "Sailors & Deckhands"
    t.integer "character_id"
    t.integer "charisma", default: 10, null: false
    t.integer "constitution", default: 10, null: false
    t.datetime "created_at", null: false
    t.integer "current_hp", default: 6, null: false
    t.decimal "daily_wage_gp", precision: 8, scale: 2, default: "0.3"
    t.integer "dexterity", default: 10, null: false
    t.integer "fort_save", default: 2, null: false
    t.integer "intelligence", default: 10, null: false
    t.integer "max_hp", default: 6, null: false
    t.string "name", null: false
    t.text "notes"
    t.string "race_class", default: "Human Commoner 1"
    t.integer "race_id"
    t.integer "ref_save", default: 1, null: false
    t.string "role_name", default: "Able Seaman", null: false
    t.json "skill_ranks", default: {}, null: false
    t.string "skill_summary"
    t.string "speed", default: "30 ft."
    t.integer "strength", default: 10, null: false
    t.datetime "updated_at", null: false
    t.integer "vehicle_id"
    t.integer "vehicle_weapon_id"
    t.string "weapon_damage", default: "1d6"
    t.integer "will_save", default: 0, null: false
    t.integer "wisdom", default: 10, null: false
    t.index ["character_id"], name: "index_npcs_on_character_id"
    t.index ["race_id"], name: "index_npcs_on_race_id"
    t.index ["vehicle_id"], name: "index_npcs_on_vehicle_id"
    t.index ["vehicle_weapon_id"], name: "index_npcs_on_vehicle_weapon_id"
  end

  create_table "races", force: :cascade do |t|
    t.integer "base_speed", default: 30, null: false
    t.string "bonus_languages"
    t.datetime "created_at", null: false
    t.string "creature_type", default: "Humanoid", null: false
    t.text "description"
    t.string "favored_class", default: "Any", null: false
    t.string "key", null: false
    t.json "languages", default: [], null: false
    t.integer "level_adjustment", default: 0, null: false
    t.json "modifiers", default: [], null: false
    t.string "name", null: false
    t.string "size", default: "Medium", null: false
    t.string "source_book", default: "Player's Handbook", null: false
    t.datetime "updated_at", null: false
    t.index ["key"], name: "index_races_on_key", unique: true
    t.index ["name"], name: "index_races_on_name", unique: true
    t.index ["source_book"], name: "index_races_on_source_book"
  end

  create_table "sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "slot_types", force: :cascade do |t|
    t.string "category"
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_slot_types_on_name", unique: true
  end

  create_table "special_abilities", force: :cascade do |t|
    t.integer "bonus_equivalent", default: 1, null: false
    t.string "category", default: "weapon", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.json "modifiers", default: [], null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_special_abilities_on_name", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.string "role", default: "player", null: false
    t.datetime "updated_at", null: false
    t.string "username", null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
    t.index ["username"], name: "index_users_on_username", unique: true
  end

  create_table "vehicle_weapons", force: :cascade do |t|
    t.integer "ammo_count", default: 20
    t.integer "assigned_crew_count", default: 1, null: false
    t.decimal "cost", precision: 10, scale: 2, default: "0.0"
    t.datetime "created_at", null: false
    t.integer "crew_required", default: 1
    t.string "critical", default: "19-20/x2"
    t.integer "current_hp", default: 50
    t.string "damage", default: "3d8"
    t.string "facing", default: "swivel", null: false
    t.integer "hardness", default: 5
    t.integer "max_hp", default: 50
    t.string "mount_type", default: "Light", null: false
    t.string "name", null: false
    t.text "notes"
    t.string "range_increment", default: "120 ft."
    t.integer "reload_actions", default: 2
    t.integer "reload_step_index", default: 0, null: false
    t.integer "reload_step_rounds", default: 0, null: false
    t.datetime "updated_at", null: false
    t.integer "vehicle_id", null: false
    t.index ["vehicle_id"], name: "index_vehicle_weapons_on_vehicle_id"
  end

  create_table "vehicles", force: :cascade do |t|
    t.integer "captain_id"
    t.string "captain_type"
    t.integer "cargo", default: 0
    t.integer "character_id", null: false
    t.integer "complement", default: 0
    t.decimal "cost", precision: 12, scale: 2, default: "0.0"
    t.datetime "created_at", null: false
    t.integer "current_complement", default: 0
    t.integer "current_rigging_hp"
    t.string "description"
    t.integer "heavy_mounts", default: 0
    t.integer "helmsman_id"
    t.integer "hull_section_ac", default: 10
    t.integer "hull_section_hardness", default: 5
    t.integer "hull_section_hp", default: 0
    t.integer "hull_sections", default: 1
    t.json "hull_sections_current_hp", default: [], null: false
    t.integer "light_mounts", default: 0
    t.integer "max_capacity", default: 0
    t.string "name", null: false
    t.text "notes"
    t.integer "overall_ac", default: 10
    t.integer "rigging_ac", default: 10
    t.integer "rigging_hardness", default: 0
    t.integer "rigging_hp", default: 0
    t.integer "rigging_sections", default: 1, null: false
    t.json "rigging_sections_current_hp", default: [], null: false
    t.integer "seaworthiness", default: 0
    t.integer "ship_handling", default: 0
    t.string "size", default: "Colossal"
    t.string "space"
    t.string "speed"
    t.datetime "updated_at", null: false
    t.string "vehicle_type", default: "Ship"
    t.integer "watch", default: 1
    t.index ["captain_type", "captain_id"], name: "index_vehicles_on_captain"
    t.index ["character_id"], name: "index_vehicles_on_character_id"
    t.index ["helmsman_id"], name: "index_vehicles_on_helmsman_id"
  end

  add_foreign_key "character_assets", "characters"
  add_foreign_key "character_assets", "vehicles"
  add_foreign_key "character_class_levels", "character_classes"
  add_foreign_key "character_feats", "characters"
  add_foreign_key "character_feats", "feats"
  add_foreign_key "character_item_special_abilities", "character_items"
  add_foreign_key "character_item_special_abilities", "special_abilities"
  add_foreign_key "character_items", "characters"
  add_foreign_key "character_items", "items"
  add_foreign_key "character_slots", "character_items"
  add_foreign_key "character_slots", "characters"
  add_foreign_key "character_slots", "slot_types"
  add_foreign_key "characters", "races"
  add_foreign_key "characters", "users"
  add_foreign_key "loadout_slots", "character_items"
  add_foreign_key "loadout_slots", "loadouts"
  add_foreign_key "loadout_slots", "slot_types"
  add_foreign_key "loadouts", "characters"
  add_foreign_key "npcs", "characters"
  add_foreign_key "npcs", "races"
  add_foreign_key "npcs", "vehicle_weapons", on_delete: :nullify
  add_foreign_key "npcs", "vehicles"
  add_foreign_key "sessions", "users"
  add_foreign_key "vehicle_weapons", "vehicles"
  add_foreign_key "vehicles", "characters"
  add_foreign_key "vehicles", "npcs", column: "helmsman_id", on_delete: :nullify
end
