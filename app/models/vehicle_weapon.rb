class VehicleWeapon < ApplicationRecord
  belongs_to :vehicle

  MOUNT_TYPES = %w[Light Heavy].freeze

  validates :name, presence: true
  validates :mount_type, inclusion: { in: MOUNT_TYPES }
  validate :within_vehicle_mount_capacity, on: :create

  before_validation :sync_initial_hp, on: :create

  # D&D 3.5e DMG / Stormwrack Ship-Mounted Siege Engines
  SRD_CATALOG = [
    {
      name: "Light Ballista",
      mount_type: "Light",
      damage: "3d8",
      critical: "19-20/x2",
      range_increment: "120 ft.",
      crew_required: 1,
      reload_actions: 2,
      max_hp: 50,
      hardness: 5,
      ammo_count: 20,
      cost: 500.0,
      notes: "Huge crossbow on pintle mount; uses Profession (siege engineer) or ranged attack (-4 nonproficient)."
    },
    {
      name: "Springal (Arrow Volley)",
      mount_type: "Light",
      damage: "4d6",
      critical: "20/x2",
      range_increment: "60 ft. (cone)",
      crew_required: 2,
      reload_actions: 4,
      max_hp: 60,
      hardness: 5,
      ammo_count: 10,
      cost: 1200.0,
      notes: "Fires a 60-ft. cone of heavy darts (Reflex DC 15 half); ideal for clearing enemy decks."
    },
    {
      name: "Light Catapult (Onager)",
      mount_type: "Light",
      damage: "4d6",
      critical: "20/x2",
      range_increment: "150 ft. (100 ft. min)",
      crew_required: 2,
      reload_actions: 3,
      max_hp: 50,
      hardness: 5,
      ammo_count: 15,
      cost: 550.0,
      notes: "Indirect fire (DC 15 attack roll to hit square); deals crushing stone or alchemical fire damage."
    },
    {
      name: "Heavy Ballista",
      mount_type: "Heavy",
      damage: "4d8",
      critical: "19-20/x2",
      range_increment: "180 ft.",
      crew_required: 3,
      reload_actions: 4,
      max_hp: 80,
      hardness: 5,
      ammo_count: 20,
      cost: 1000.0,
      notes: "Gargantuan swivel-mounted bolt thrower capable of piercing enemy hull sections."
    },
    {
      name: "Heavy Catapult",
      mount_type: "Heavy",
      damage: "6d6",
      critical: "20/x2",
      range_increment: "200 ft. (100 ft. min)",
      crew_required: 4,
      reload_actions: 5,
      max_hp: 100,
      hardness: 5,
      ammo_count: 15,
      cost: 800.0,
      notes: "Deck-mounted heavy stone thrower; indirect fire against hull sections or rigging."
    },
    {
      name: "Light Bombard (Cannon)",
      mount_type: "Heavy",
      damage: "6d8",
      critical: "20/x3",
      range_increment: "150 ft.",
      crew_required: 3,
      reload_actions: 4,
      max_hp: 90,
      hardness: 10,
      ammo_count: 20,
      cost: 3000.0,
      notes: "Gunpowder/alchemical cannon (DMG Renaissance/Stormwrack variant); requires 1 keg powder + shot."
    },
    {
      name: "Great Bombard (Heavy Cannon)",
      mount_type: "Heavy",
      damage: "6d10",
      critical: "20/x3",
      range_increment: "200 ft.",
      crew_required: 4,
      reload_actions: 8,
      max_hp: 90,
      hardness: 10,
      ammo_count: 20,
      cost: 8000.0,
      notes: "Gunpowder/alchemical cannon (DMG Renaissance/Stormwrack variant); requires 1 keg powder + shot."
    }
  ].freeze

  def destroyed?
    max_hp.to_i > 0 && current_hp.to_i <= 0
  end

  def damage!(raw_damage, bypass_hardness: false)
    effective = bypass_hardness ? raw_damage.to_i : [ raw_damage.to_i - hardness.to_i, 0 ].max
    return if effective <= 0

    new_hp = [ current_hp.to_i - effective, 0 ].max
    update_column(:current_hp, new_hp)
  end

  def repair!(amount)
    return if amount.to_i <= 0

    new_hp = [ current_hp.to_i + amount.to_i, max_hp.to_i ].min
    update_column(:current_hp, new_hp)
  end

  private

  def sync_initial_hp
    self.max_hp = 50 if max_hp.to_i <= 0
    self.current_hp = max_hp if current_hp.nil?
  end

  def within_vehicle_mount_capacity
    return unless vehicle

    if mount_type == "Light" && vehicle.available_light_mounts <= 0
      errors.add(:base, "No open Light Mounts available (#{vehicle.light_mounts} max).")
    elsif mount_type == "Heavy" && vehicle.available_heavy_mounts <= 0
      errors.add(:base, "No open Heavy Mounts available (#{vehicle.heavy_mounts} max).")
    end
  end
end
