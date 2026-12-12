class Vehicle < ApplicationRecord
  belongs_to :character
  before_save :sync_hull_and_rigging_hp

  VEHICLE_TYPES = [ "Ship", "Land Vehicle", "Airship", "Submersible" ].freeze
  SIZES = %w[Medium Large Huge Gargantuan Colossal].freeze

  validates :name, presence: true
  validates :cost, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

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
      light_mounts: 1,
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
      light_mounts: 2,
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
      light_mounts: 4,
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
      light_mounts: 8,
      heavy_mounts: 4,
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
  def damage_section!(index, raw_damage, bypass_hardness: false)
    list = section_hp_list.dup
    return unless index.between?(0, list.size - 1)

    effective_damage = bypass_hardness ? raw_damage.to_i : [ raw_damage.to_i - hull_section_hardness.to_i, 0 ].max
    list[index] = [ list[index] - effective_damage, 0 ].max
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

  def repair_all!
    update!(
      hull_sections_current_hp: Array.new([ hull_sections.to_i, 1 ].max, hull_section_hp.to_i),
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
end
