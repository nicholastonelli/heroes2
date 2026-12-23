class Vehicle < ApplicationRecord
  belongs_to :character
  before_save :sync_hull_and_rigging_hp
  has_many :character_assets, dependent: :nullify
  has_many :npcs, dependent: :nullify


  belongs_to :helmsman, class_name: "Npc", optional: true
  belongs_to :captain, polymorphic: true, optional: true

  validate :helmsman_must_be_aboard
  validate :captain_must_be_valid

  VEHICLE_TYPES = [ "Ship", "Land Vehicle", "Airship", "Submersible" ].freeze
  SIZES = %w[Medium Large Huge Gargantuan Colossal].freeze

  validates :name, presence: true
  validates :cost, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  has_many :vehicle_weapons, dependent: :destroy

  def captain_sailor_modifier
    return 0 unless captain

    if captain.is_a?(Npc)
      match = captain.skill_summary.to_s.match(/Profession\s*\(\s*sailor\s*\)\s*([+-]?\d+)/i)
      match ? match[1].to_i : 0
    elsif captain.is_a?(Character)
      ranks = captain.skill_ranks.to_h
      sailor_ranks = (ranks["Profession (sailor)"] || ranks["profession_sailor"] || 0).to_i
      wis_mod = captain.wisdom.present? ? ((captain.wisdom.to_i - 10) / 2) : 0
      sailor_ranks + wis_mod
    else
      0
    end
  end


  def helmsman_sailor_modifier
    return 0 unless helmsman

    match = helmsman.skill_summary.to_s.match(/Profession\s*\(\s*sailor\s*\)\s*([+-]?\d+)/i)
    match ? match[1].to_i : 0
  end

  def installed_light_mounts
    vehicle_weapons.where(mount_type: "Light").count
  end

  def installed_heavy_mounts
    vehicle_weapons.where(mount_type: "Heavy").count
  end

  def available_light_mounts
    [ light_mounts.to_i - installed_light_mounts, 0 ].max
  end

  def available_heavy_mounts
    [ heavy_mounts.to_i - installed_heavy_mounts, 0 ].max
  end

  def active_crew
    npcs.aboard
  end

  def over_passenger_capacity?
    max_capacity.to_i > 0 && current_complement.to_i > max_capacity.to_i
  end

  def daily_payroll_gp
    npcs.sum(:daily_wage_gp).to_f
  end

  def weekly_payroll_gp
    daily_payroll_gp * 7.0
  end
  # D&D 3.5e Stormwrack / SRD Ship & Vehicle Presets
  SRD_PRESETS = [
    {
      name: "Keelboat",
      vehicle_type: "Ship",
      size: "Colossal",
      description: "Single-masted coastal and river vessel with oars.",
      seaworthiness: 0,
      ship_handling: 0,
      speed: "Wind × 15 ft. (average) or Oars 10 ft.",
      overall_ac: -3,
      hull_sections: 12,
      hull_section_hp: 40,
      hull_section_ac: 3,
      hull_section_hardness: 5,
      rigging_hp: 40,
      rigging_ac: 3,
      rigging_hardness: 0,
      light_mounts: 2,
      heavy_mounts: 0,
      space: "60 ft. by 20 ft.",
      complement: 15,
      current_complement: 15,
      max_capacity: 50,
      watch: 3,
      cargo: 50,
      cost: 3000.0,
      notes: ""
    },
    {
      name: "Longship",
      vehicle_type: "Ship",
      size: "Colossal",
      description: "Oared and single-masted raiding and coastal transport vessel.",
      seaworthiness: 0,
      ship_handling: 2,
      speed: "Wind × 20 ft. (average) or Oars 15 ft.",
      overall_ac: -3,
      hull_sections: 16,
      hull_section_hp: 50,
      hull_section_ac: 3,
      hull_section_hardness: 5,
      rigging_hp: 60,
      rigging_ac: 3,
      rigging_hardness: 0,
      light_mounts: 4,
      heavy_mounts: 0,
      space: "75 ft. by 20 ft.",
      complement: 50,
      current_complement: 50,
      max_capacity: 120,
      watch: 10,
      cargo: 50,
      cost: 10000.0,
      notes: ""
    },
    {
      name: "Caravel",
      vehicle_type: "Ship",
      size: "Colossal",
      description: "Agile ocean-going sailing ship with lateen sails.",
      seaworthiness: 2,
      ship_handling: 2,
      speed: "Wind × 30 ft. (good)",
      overall_ac: -3,
      hull_sections: 16,
      hull_section_hp: 50,
      hull_section_ac: 3,
      hull_section_hardness: 5,
      rigging_hp: 80,
      rigging_ac: 3,
      rigging_hardness: 0,
      light_mounts: 8,
      heavy_mounts: 0,
      space: "75 ft. by 20 ft.",
      complement: 20,
      current_complement: 20,
      max_capacity: 100,
      watch: 4,
      cargo: 60,
      cost: 10000.0,
      notes: ""
    },
    {
      name: "Greatship",
      vehicle_type: "Ship",
      size: "Colossal",
      description: "Heavy multi-decked warship and treasure transport.",
      seaworthiness: 6,
      ship_handling: -4,
      speed: "Wind × 25 ft. (poor)",
      overall_ac: -3,
      hull_sections: 240,
      hull_section_hp: 80,
      hull_section_ac: 3,
      hull_section_hardness: 5,
      rigging_sections: 4,
      rigging_hp: 80,
      rigging_ac: 1,
      rigging_hardness: 0,
      light_mounts: 24,
      heavy_mounts: 8,
      space: "150 ft. by 40 ft. (draft 20 ft.)",
      complement: 500,
      current_complement: 0,
      max_capacity: 300,
      watch: 20,
      cargo: 500,
      cost: 60000.0,
      notes: ""
    },
    {
      name: "Galleon",
      vehicle_type: "Ship",
      size: "Colossal",
      description: "Heavy multi-decked warship and treasure transport.",
      seaworthiness: 4,
      ship_handling: -2,
      speed: "Wind × 25 ft. (poor)",
      overall_ac: -3,
      hull_sections: 48,
      hull_section_hp: 70,
      hull_section_ac: 3,
      hull_section_hardness: 5,
      rigging_hp: 160,
      rigging_ac: 3,
      rigging_hardness: 0,
      light_mounts: 16,
      heavy_mounts: 8,
      space: "130 ft. by 30 ft.",
      complement: 130,
      current_complement: 130,
      max_capacity: 300,
      watch: 15,
      cargo: 150,
      cost: 30000.0,
      notes: ""
    },
    {
      name: "Wagon",
      vehicle_type: "Land Vehicle",
      size: "Large",
      description: "Four-wheeled open wooden cargo wagon.",
      seaworthiness: nil,
      ship_handling: 0,
      speed: "Drawn (team speed)",
      overall_ac: 4,
      hull_sections: 1,
      hull_section_hp: 30,
      hull_section_ac: 4,
      hull_section_hardness: 5,
      rigging_hp: 0,
      rigging_ac: nil,
      rigging_hardness: 0,
      light_mounts: 0,
      heavy_mounts: 0,
      space: "10 ft. by 5 ft.",
      complement: 1,
      current_complement: 1,
      max_capacity: 5,
      watch: 1,
      cargo: 2,
      cost: 35.0,
      notes: ""
    }
  ].freeze

  # Cargo Section
  def cargo_capacity_lbs
    cargo.to_f * 2000.0
  end

  def current_cargo_lbs
    character_assets.sum("quantity * unit_weight_lbs").to_f
  end

  def current_cargo_tons
    current_cargo_lbs / 2000.0
  end

  def cargo_value_gp
    character_assets.sum("quantity * unit_value").to_f
  end

  def cargo_overloaded?
    cargo.to_f >= 0 && current_cargo_lbs > cargo_capacity_lbs
  end

  # Returns an array of current HP integers for each hull section (e.g., [50, 32, 0, 50])
  def section_hp_list
    count = [ hull_sections.to_i, 1 ].max
    max_hp = hull_section_hp.to_i
    raw = Array(hull_sections_current_hp).map(&:to_i)

    if raw.size == count
      raw
    elsif raw.size > count
      raw.first(count)
    else
      raw + Array.new(count - raw.size, max_hp)
    end
  end

  def current_total_hull_hp
    section_hp_list.sum
  end

  def total_hull_hp
    hull_sections.to_i * hull_section_hp.to_i
  end

  def breached_sections_count
    section_hp_list.count { |hp| hp <= 0 }
  end

  # Stormwrack sinking rule: ship sinks if 1/4 of its hull sections (min 1) are reduced to 0 HP
  def sinking_threshold
    [ (hull_sections.to_i / 4.0).floor, 1 ].max
  end

  def sinking?
    hull_section_hp.to_i > 0 && breached_sections_count >= sinking_threshold
  end

  # Apply damage to a specific 0-based section index (optionally subtracting hardness)
  # take damage equal to half their current hp (rounded down), cascading if any hit 0 hp.
  def damage_section!(index, raw_damage, bypass_hardness: false)
    list = section_hp_list.dup
    return unless index.between?(0, list.size - 1)

    effective_damage = bypass_hardness ? raw_damage.to_i : [ raw_damage.to_i - hull_section_hardness.to_i, 0 ].max
    return if effective_damage <= 0

    was_intact = list[index] > 0
    list[index] = [ list[index] - effective_damage, 0 ].max

    if was_intact && list[index] == 0
      cascade_breach!(list, index)
    end

    update!(hull_sections_current_hp: list)
  end

  # Rigging

  def rigging_hp_list
    return [] if rigging_hp.to_i <= 0 || rigging_sections.to_i <= 0

    count = rigging_sections.to_i
    max_hp = rigging_hp.to_i
    raw = Array(rigging_sections_current_hp).map(&:to_i)

    if raw.size == count
      raw
    elsif raw.size > count
      raw.first(count)
    else
      raw + Array.new(count - raw.size, max_hp)
    end
  end

  def current_total_rigging_hp
    rigging_hp_list.sum
  end

  def total_rigging_hp
    rigging_sections.to_i * rigging_hp.to_i
  end

  def disabled_rigging_count
    rigging_hp_list.count { |hp| hp <= 0 }
  end

  # In Stormwrack, each disabled mast/rigging section reduces wind propulsion; 0 HP on all disables sails
  def rigging_disabled?
    rigging_sections.to_i > 0 && rigging_hp.to_i > 0 && disabled_rigging_count >= rigging_sections.to_i
  end

  def damage_rigging_section!(index, raw_damage, bypass_hardness: false)
    list = rigging_hp_list.dup
    return unless index.between?(0, list.size - 1)

    effective_damage = bypass_hardness ? raw_damage.to_i : [ raw_damage.to_i - rigging_hardness.to_i, 0 ].max
    list[index] = [ list[index] - effective_damage, 0 ].max
    update!(rigging_sections_current_hp: list)
  end

  def repair_rigging_section!(index, amount)
    list = rigging_hp_list.dup
    return unless index.between?(0, list.size - 1)

    list[index] = [ list[index] + amount.to_i, rigging_hp.to_i ].min
    update!(rigging_sections_current_hp: list)
  end

  # Repair a specific section up to hull_section_hp
  def repair_section!(index, amount)
    list = section_hp_list.dup
    return unless index.between?(0, list.size - 1)

    list[index] = [ list[index] + amount.to_i, hull_section_hp.to_i ].min
    update!(hull_sections_current_hp: list)
  end

  def repair_all_hull!
    update!(
      hull_sections_current_hp: Array.new([ hull_sections.to_i, 1 ].max, hull_section_hp.to_i)
    )
  end

  def repair_all_rigging!
    update!(
      rigging_sections_current_hp: Array.new([ rigging_sections.to_i, 0 ].max, rigging_hp.to_i)
    )
  end

  def undercrewed?
    current_complement.to_i < complement.to_i
  end

  def effective_current_rigging_hp
    return 0 if rigging_hp.to_i <= 0
    current_rigging_hp.nil? ? rigging_hp.to_i : current_rigging_hp.to_i
  end

  def rigging_disabled?
    rigging_hp.to_i > 0 && effective_current_rigging_hp <= 0
  end

  def damage_rigging!(raw_damage, bypass_hardness: false)
    return if rigging_hp.to_i <= 0

    effective_damage = bypass_hardness ? raw_damage.to_i : [ raw_damage.to_i - rigging_hardness.to_i, 0 ].max
    updated_hp = [ effective_current_rigging_hp - effective_damage, 0 ].max
    update!(current_rigging_hp: updated_hp)
  end

  def repair_rigging!(amount)
    return if rigging_hp.to_i <= 0

    updated_hp = [ effective_current_rigging_hp + amount.to_i, rigging_hp.to_i ].min
    update!(current_rigging_hp: updated_hp)
  end

  private

  def captain_must_be_valid
    return if captain.blank?

    if captain.is_a?(Npc) && captain.vehicle_id != id
      errors.add(:captain, "must be assigned to this vessel")
    end
  end

  def helmsman_must_be_aboard
    return if helmsman.blank?
    return if helmsman.vehicle_id == id

    errors.add(:helmsman, "must be assigned to this vessel")
  end

  def sync_hull_and_rigging_hp
    if new_record? || hull_sections_changed? || hull_section_hp_changed? || hull_sections_current_hp.blank?
      self.hull_sections_current_hp = section_hp_list.map { |hp| [ hp, hull_section_hp.to_i ].min }
    end

    if rigging_hp.to_i <= 0
      self.rigging_sections = 0
      self.rigging_sections_current_hp = []
    else
      self.rigging_sections = 1 if rigging_sections.to_i <= 0
      if new_record? || rigging_sections_changed? || rigging_hp_changed? || rigging_sections_current_hp.blank?
        self.rigging_sections_current_hp = rigging_hp_list.map { |hp| [ hp, rigging_hp.to_i ].min }
      end
    end
  end


  def cascade_breach!(list, initial_breach_index)
    queue = [ initial_breach_index ]

    while (breached_idx = queue.shift)
      adjacent_indices_for(breached_idx, list.size).each do |adj_idx|
        next if list[adj_idx] <= 0

        # Adjacent sections take half their current hp (min 1) in structural stress damage
        splash_damage = [ list[adj_idx] / 2, 1 ].max
        list[adj_idx] = [ list[adj_idx] - splash_damage, 0 ].max
        queue << adj_idx if list[adj_idx] == 0
      end
    end
  end

  # Linear hull layout by default (Sec #1 <-> Sec #2 <-> ... <-> Sec #N)
  # Two-column Port (even indices) / Starboard (odd indices) hull grid:
  # Row 0 (Bow):   [0: Port]   [1: Starboard]
  # Row 1 (Mid):   [2: Port]   [3: Starboard]
  # Row 2 (Stern): [4: Port]   [5: Starboard]
  def adjacent_indices_for(index, total_sections)
    return [] if total_sections <= 1

    # Small single-column boats (like Rowboats or Carts with 1-3 sections) use linear adjacency
    if total_sections <= 3
      neighbors = []
      neighbors << index - 1 if index > 0
      neighbors << index + 1 if index < total_sections - 1
      return neighbors
    end

    neighbors = []
    # Fore neighbor (one row forward on the same side)
    neighbors << index - 2 if index - 2 >= 0
    # Aft neighbor (one row back on the same side)
    neighbors << index + 2 if index + 2 < total_sections

    # Across-beam neighbor (Port <-> Starboard)
    if index.even?
      neighbors << index + 1 if index + 1 < total_sections
    else
      neighbors << index - 1
    end

    neighbors
  end
end
