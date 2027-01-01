class Npc < ApplicationRecord
  belongs_to :character, optional: true
  belongs_to :vehicle, optional: true
  belongs_to :vehicle_weapon, optional: true
  belongs_to :race, optional: true

  has_many :character_class_levels, as: :owner, dependent: :destroy
  has_many :character_classes, through: :character_class_levels

  validate :vehicle_weapon_belongs_to_same_vehicle
  after_commit :sync_weapon_crew_counts, on: [ :create, :update, :destroy ]
  after_commit :clear_stale_ship_roles, on: [ :update, :destroy ]
  before_validation :clear_weapon_if_vehicle_changed


  CATEGORIES = [ "Sailors & Deckhands", "Ship's Officers", "Marines & Siege Crew", "Specialists", "Organization & Retainers" ].freeze
  ASSIGNMENT_STATUSES = [ "Aboard Ship", "Deployed to Battle", "Organization Duty", "On Shore / Leave" ].freeze

  ABILITY_STATS = %w[strength dexterity constitution intelligence wisdom charisma].freeze

  # Effective ability score = base score + racial modifier
  def effective_ability(stat)
    stat_key = stat.to_s
    base = public_send(stat_key).to_i
    racial_bonus = racial_modifiers
                     .select { |m| m["stat"] == stat_key }
                     .sum { |m| m["value"].to_i }
    base + racial_bonus
  end

  def ability_mod(stat)
    ((effective_ability(stat) - 10) / 2.0).floor
  end

  def str_mod = ability_mod(:strength)
  def dex_mod = ability_mod(:dexterity)
  def con_mod = ability_mod(:constitution)
  def int_mod = ability_mod(:intelligence)
  def wis_mod = ability_mod(:wisdom)
  def cha_mod = ability_mod(:charisma)

  def racial_modifiers
    race ? Array(race.modifiers) : []
  end

  def size_mod
    race ? race.size_mod : 0
  end

  def effective_speed
    race ? "#{race.base_speed} ft." : (speed.presence || "30 ft.")
  end

  def total_level
    character_class_levels.sum(:level)
  end

  def total_bab
    character_class_levels.includes(:character_class).sum(&:bab_contribution)
  end

  def total_fortitude
    character_class_levels.includes(:character_class).sum(&:fort_contribution) + con_mod
  end

  def total_reflex
    character_class_levels.includes(:character_class).sum(&:ref_contribution) + dex_mod
  end

  def total_will
    character_class_levels.includes(:character_class).sum(&:will_contribution) + wis_mod
  end

  def calculated_ac
    natural_armor = racial_modifiers
                      .select { |m| m["stat"] == "natural_armor" }
                      .sum { |m| m["value"].to_i }
    armor_bonus   = racial_modifiers
                      .select { |m| m["stat"] == "armor_bonus" }
                      .sum { |m| m["value"].to_i }

    10 + dex_mod + size_mod + natural_armor + armor_bonus
  end

  # e.g., "Human Warrior 2 / Expert 1" (falls back to legacy race_class string)
  def display_race_class
    levels = character_class_levels.includes(:character_class).order(:id)
    return race_class if race.blank? && levels.empty?

    parts = []
    parts << race.name if race.present?
    parts << levels.map { |ccl| "#{ccl.name} #{ccl.level}" }.join(" / ") if levels.any?
    parts.join(" ")
  end

  def hit_dice_summary
    levels = character_class_levels.includes(:character_class).order(:id)
    return "1d6" if levels.empty?

    levels.map { |ccl| "#{ccl.level}d#{ccl.hit_die}" }.join(" + ")
  end

  # Syncs legacy flat columns (race_class, saves, AC, speed, attack_bonus) from Race + Class Levels
  def recalculate_stats_from_build!(reset_hp: false)
    return if race.blank? && character_class_levels.empty?

    attrs = {
      race_class: display_race_class,
      speed: effective_speed,
      armor_class: calculated_ac,
      fort_save: total_fortitude,
      ref_save: total_reflex,
      will_save: total_will,
      attack_bonus: format("%+d", total_bab + str_mod + size_mod)
    }

    if reset_hp && character_class_levels.any?
      # D&D 3.5e NPC average HP per HD: max at 1st HD, average (rounded down/standard) after, + Con mod per HD
      levels = character_class_levels.includes(:character_class).order(:id).to_a
      first_hd = levels.first.hit_die
      total_hd = levels.sum(&:level)
      remaining_hd_hp = levels.each_with_index.sum do |ccl, idx|
        hd_count = idx.zero? ? (ccl.level - 1) : ccl.level
        avg_per_die = (ccl.hit_die / 2.0).ceil
        hd_count * avg_per_die
      end
      computed_hp = [ first_hd + remaining_hd_hp + (total_hd * con_mod), total_hd ].max
      attrs[:max_hp] = computed_hp
      attrs[:current_hp] = computed_hp
    end

    update!(attrs)
  end

  validates :name, presence: true
  validates :role_name, presence: true
  validates :daily_wage_gp, numericality: { greater_than_or_equal_to: 0 }

  scope :aboard, -> { where(assignment_status: "Aboard Ship").where.not(vehicle_id: nil) }
  scope :unassigned_or_away, -> { where(vehicle_id: nil).or(where.not(assignment_status: "Aboard Ship")) }

  before_validation :sync_initial_hp, on: :create
  after_commit :sync_vehicle_complements

  # D&D 3.5e Stormwrack / DMG Crew & Hireling Wage Presets
  STORMWRACK_ROLES = [
    { role_name: "Landsman / Oarsman (Unskilled)", category: "Sailors & Deckhands", race_class: "Human Commoner 1", daily_wage_gp: 0.10, skill_summary: "Profession (sailor) +0, Use Rope +1", notes: "1 sp/day (DMG p. 105) — Basic rowing and cargo hauling" },
    { role_name: "Able Seaman (Trained Sailor)", category: "Sailors & Deckhands", race_class: "Human Expert 1", daily_wage_gp: 0.30, skill_summary: "Profession (sailor) +5, Climb +4, Use Rope +5", notes: "3 sp/day (Stormwrack p. 94) — Full rigging and watch duty" },
    { role_name: "Veteran Topman", category: "Sailors & Deckhands", race_class: "Human Expert 2", daily_wage_gp: 0.50, skill_summary: "Profession (sailor) +8, Climb +7, Balance +6", notes: "5 sp/day — Elite rigging specialist" },
    { role_name: "Boatswain (Bosun)", category: "Ship's Officers", race_class: "Human Expert 3", daily_wage_gp: 1.00, skill_summary: "Profession (sailor) +8, Craft (shipmaking) +6, Intimidate +5", notes: "1 gp/day — Oversees deck crew and repairs" },
    { role_name: "Navigator / Sailing Master", category: "Ship's Officers", race_class: "Human Expert 4", daily_wage_gp: 2.00, skill_summary: "Profession (sailor) +10, Knowledge (geography) +8, Survival +6", notes: "2 gp/day — Charts courses and reads weather" },
    { role_name: "First Mate", category: "Ship's Officers", race_class: "Human Fighter 2 / Expert 2", daily_wage_gp: 3.00, skill_summary: "Profession (sailor) +10, Diplomacy +6, Intimidate +7", notes: "3 gp/day — Second-in-command" },
    { role_name: "Hired Captain", category: "Ship's Officers", race_class: "Human Fighter 3 / Expert 3", daily_wage_gp: 5.00, skill_summary: "Profession (sailor) +12, Knowledge (nature) +6, Intimidate +8", notes: "5 gp/day — Full master-and-commander" },
    { role_name: "Ship's Marine", category: "Marines & Siege Crew", race_class: "Human Warrior 1", daily_wage_gp: 0.50, skill_summary: "Attack +2, Balance +2, Swim +2", notes: "5 sp/day — Boarding defense and deck security" },
    { role_name: "Siege Engineer / Gunner", category: "Marines & Siege Crew", race_class: "Human Expert 2", daily_wage_gp: 1.00, skill_summary: "Profession (siege engineer) +7, Craft (siege engine) +5", notes: "1 gp/day — Fires ballistae/catapults without penalty" },
    { role_name: "Ship's Carpenter", category: "Specialists", race_class: "Human Expert 3", daily_wage_gp: 1.00, skill_summary: "Craft (shipmaking) +8, Profession (sailor) +4", notes: "1 gp/day — Repairs hull and rigging damage at sea" },
    { role_name: "Ship's Surgeon", category: "Specialists", race_class: "Human Expert 3", daily_wage_gp: 2.00, skill_summary: "Heal +8, Profession (herbalist) +5", notes: "2 gp/day — Treats wounds and sea illnesses" }
  ].freeze

  SRD_HIRELING_ROLES = [
    # Hireling, Untrained (1 sp per day — d20 SRD Goods and Services)
    { role_name: "Laborer (Untrained Hireling)", category: "Specialists", race_class: "Human Commoner 1", daily_wage_gp: 0.10, max_hp: 4, armor_class: 10, attack_bonus: "+0", weapon_damage: "1d4 (club)", fort_save: 0, ref_save: 0, will_save: 0, speed: "30 ft.", skill_summary: "Climb +2, Handle Animal +2", notes: "1 sp/day — Untrained menial worker (d20 SRD)" },
    { role_name: "Porter (Untrained Hireling)", category: "Specialists", race_class: "Human Commoner 1", daily_wage_gp: 0.10, max_hp: 4, armor_class: 10, attack_bonus: "+0", weapon_damage: "1d4 (club)", fort_save: 0, ref_save: 0, will_save: 0, speed: "30 ft.", skill_summary: "Climb +2, Use Rope +2", notes: "1 sp/day — Untrained menial worker (d20 SRD)" },
    { role_name: "Cook (Untrained Hireling)", category: "Specialists", race_class: "Human Commoner 1", daily_wage_gp: 0.10, max_hp: 4, armor_class: 10, attack_bonus: "+0", weapon_damage: "1d4 (dagger)", fort_save: 0, ref_save: 0, will_save: 0, speed: "30 ft.", skill_summary: "Profession (cook) +4", notes: "1 sp/day — Untrained menial worker (d20 SRD)" },
    { role_name: "Maid (Untrained Hireling)", category: "Specialists", race_class: "Human Commoner 1", daily_wage_gp: 0.10, max_hp: 4, armor_class: 10, attack_bonus: "+0", weapon_damage: "1d3 (unarmed)", fort_save: 0, ref_save: 0, will_save: 0, speed: "30 ft.", skill_summary: "Listen +2, Spot +2", notes: "1 sp/day — Untrained menial worker (d20 SRD)" },

    # Hireling, Trained (3 sp per day minimum — d20 SRD Goods and Services)
    { role_name: "Mercenary Warrior (Trained Hireling)", category: "Marines & Siege Crew", race_class: "Human Warrior 1", daily_wage_gp: 0.30, max_hp: 8, armor_class: 15, attack_bonus: "+2", weapon_damage: "1d8+1 (longsword)", fort_save: 2, ref_save: 0, will_save: 0, speed: "30 ft.", skill_summary: "Intimidate +2, Ride +2", notes: "3 sp/day minimum — Trained hireling (d20 SRD)" },
    { role_name: "Mason (Trained Hireling)", category: "Specialists", race_class: "Human Expert 1", daily_wage_gp: 0.30, max_hp: 5, armor_class: 10, attack_bonus: "+0", weapon_damage: "1d4 (hammer)", fort_save: 0, ref_save: 0, will_save: 2, speed: "30 ft.", skill_summary: "Craft (stonemasonry) +6, Appraise +4", notes: "3 sp/day minimum — Trained hireling (d20 SRD)" },
    { role_name: "Craftsman (Trained Hireling)", category: "Specialists", race_class: "Human Expert 1", daily_wage_gp: 0.30, max_hp: 5, armor_class: 10, attack_bonus: "+0", weapon_damage: "1d4 (hammer)", fort_save: 0, ref_save: 0, will_save: 2, speed: "30 ft.", skill_summary: "Craft (varies) +6, Appraise +4", notes: "3 sp/day minimum — Trained hireling (d20 SRD)" },
    { role_name: "Scribe (Trained Hireling)", category: "Specialists", race_class: "Human Expert 1", daily_wage_gp: 0.30, max_hp: 5, armor_class: 10, attack_bonus: "+0", weapon_damage: "1d4 (dagger)", fort_save: 0, ref_save: 0, will_save: 2, speed: "30 ft.", skill_summary: "Decipher Script +6, Forgery +5", notes: "3 sp/day minimum — Trained hireling (d20 SRD)" },
    { role_name: "Teamster (Trained Hireling)", category: "Specialists", race_class: "Human Expert 1", daily_wage_gp: 0.30, max_hp: 5, armor_class: 10, attack_bonus: "+0", weapon_damage: "1d4 (club)", fort_save: 0, ref_save: 0, will_save: 2, speed: "30 ft.", skill_summary: "Handle Animal +6, Profession (driver) +5", notes: "3 sp/day minimum — Trained hireling (d20 SRD)" }
  ].freeze

  ALL_ROLES = (
    STORMWRACK_ROLES +
    SRD_HIRELING_ROLES
  ).freeze

  NAME_POOLS = {
    "Nautical & Salt" => [
      %w[Barnaby Gideon Bram Tobin Callum Fenwick Garrick Orson Silas Merrick Corvus Hal Jordan Brockton Wubby Delmar Corleone],
      %w[Saltmarsh Bilgewater Keelhaul Crowfoot Oarlock Driftwood Stormwake Barnacle Redtide Brinehook Corleone]
    ],
    "Guild & Street" => [
      %w[Pip Jasper Wren Tamsin Vesper Rook Larkin Soren Milo Nyx Fable Dax],
      %w[Quickfingers Coinclip Inkstain Nightlatch Lockpick Velvetstep Copperknuckle Whisper]
    ],
    "Free Company & Marines" => [
      %w[Alden Rowan Cedric Maren Torin Astrid Kaelen Vera Desmond Roland],
      %w[Ironshield Pikewall Blackbanner Redlance Flintlock Shieldbreaker Ashguard]
    ],
    "Assassin's Guild" => [
      %w[
        Silent Crimson Phantom Bitter Cunning Velvet Hollow Brass Nightfall Ashen Frigid Dire Jade Copper
        Iron Amber Pale Obsidian Gilded Feral Quiet Sable Cold Stray Blind Ragged Silver Dusk
        Bleak Sharp Gaunt Grim Swift Red Gray Steel Ghost Smoke Rust Venom Frost Thorn
      ],
      %w[
        Viper Jackal Mantis Foxhound Crow Panther Spider Hound Falcon Wasp Scorpion Mongoose Owl Adder
        Wolf Raven Hawk Fox Cobra Hornet Lynx Hyena Bat Rat Shark Eel Octopus Mamba
        Kestrel Vulture Shrike Heron Crane Badger Weasel Ferret Stoat Otter Boar Stag Mastiff Locust
      ]
    ]
  }.freeze

  def self.generate_unique_names(pool_key, count, existing_names: [])
    parts = NAME_POOLS[pool_key] || NAME_POOLS.values.first
    used = existing_names.to_set

    combos = parts.first.product(*parts[1..]).map { |words| words.join(" ") }.shuffle
    fresh = combos.reject { |n| used.include?(n) }
    picked = fresh.first(count)

    # If count exceeds remaining unused pairs, append an epithet/ordinal so names stay unique
    suffix_num = 2
    while picked.size < count
      base = combos[picked.size % combos.size]
      candidate = "#{base} (#{suffix_num})"
      unless used.include?(candidate) || picked.include?(candidate)
        picked << candidate
      end
      suffix_num += 1
    end

    picked
  end

  def reload_modifier_for(skill)
    summary = skill_summary.to_s

    case skill&.to_sym
    when :siege_engineer
      match = summary.match(/Profession\s*\(\s*siege engineer\s*\)\s*([+-]?\d+)/i)
      match ? match[1].to_i : 0
    when :strength
      match = summary.match(/\b(?:Strength|Str)\s*([+-]?\d+)/i)
      match ? match[1].to_i : 0
    else
      0
    end
  end

  def aboard_ship?
    vehicle_id.present? && assignment_status == "Aboard Ship"
  end

  def deployed_to_battle?
    assignment_status == "Deployed to Battle"
  end

  def incapacitated?
    max_hp.to_i > 0 && current_hp.to_i <= 0
  end

  def adjust_hp!(delta)
    updated = (current_hp.to_i + delta.to_i).clamp(-10, max_hp.to_i)
    update_column(:current_hp, updated)
  end

  private

  def clear_stale_ship_roles
    Vehicle.where(helmsman_id: id).where.not(id: vehicle_id).update_all(helmsman_id: nil)
    Vehicle.where(helmsman_id: id).update_all(helmsman_id: nil) if vehicle_weapon_id.present?

    Vehicle.where(captain_type: "Npc", captain_id: id).where.not(id: vehicle_id).update_all(captain_type: nil, captain_id: nil)
  end

  def clear_weapon_if_vehicle_changed
    self.vehicle_weapon_id = nil if will_save_change_to_vehicle_id?
  end

  def vehicle_weapon_belongs_to_same_vehicle
    return if vehicle_weapon.blank? || vehicle_id.blank?
    return if vehicle_weapon.vehicle_id == vehicle_id

    errors.add(:vehicle_weapon, "must be mounted on the same vessel")
  end

  def sync_weapon_crew_counts
    return unless destroyed? || saved_change_to_vehicle_weapon_id?

    affected_ids =
      if destroyed?
        [ vehicle_weapon_id ]
      else
        saved_change_to_vehicle_weapon_id
      end

    affected_ids.compact.uniq.each do |weapon_id|
      weapon = VehicleWeapon.find_by(id: weapon_id)
      weapon&.sync_assigned_crew_count!
    end
  end

  def sync_initial_hp
    self.max_hp = 6 if max_hp.to_i <= 0
    self.current_hp = max_hp if current_hp.nil?
  end

  def sync_vehicle_complements
    # Recalculate complement on both current and previous vehicle if reassigned
    [ vehicle_id, vehicle_id_before_last_save ].compact.uniq.each do |vid|
      v = Vehicle.find_by(id: vid)
      next unless v && !v.destroyed?

      active_count = v.npcs.aboard.count
      v.update_column(:current_complement, active_count)
    end
  end
end
