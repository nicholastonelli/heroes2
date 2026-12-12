class Vehicle < ApplicationRecord
  belongs_to :character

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

  def total_hull_hp
    hull_sections.to_i * hull_section_hp.to_i
  end

  def undercrewed?
    current_complement.to_i < complement.to_i
  end
end
