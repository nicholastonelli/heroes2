class VehicleWeapon < ApplicationRecord
  belongs_to :vehicle
  has_many :assigned_npcs, class_name: "Npc", dependent: :nullify

  MOUNT_TYPES = %w[Light Heavy].freeze
  FACINGS     = %w[swivel port starboard bow stern].freeze
  DEFAULT_ARC_DEGREES = 30.0

  FACING_CENTER_ANGLES = {
    "bow"       => 0.0,
    "starboard" => 90.0,
    "stern"     => 180.0,
    "port"      => 270.0
  }.freeze


 validates :name, presence: true
  validates :mount_type, inclusion: { in: MOUNT_TYPES }
  validates :facing, inclusion: { in: FACINGS }
  validate :within_vehicle_mount_capacity, on: :create

  before_validation :sync_initial_hp, on: :create

   scope :able_to_fire_at, ->(bearing) {
    normalized = bearing.to_s.downcase
    if normalized == "swivel"
      all
    else
      where(facing: [ "swivel", normalized ])
    end
  }

  def swivel?
    facing == "swivel"
  end

  # Total cone width in degrees (defaults to 30° -> ±15° from center)
  def firing_arc_degrees
    (self[:arc_degrees].presence || DEFAULT_ARC_DEGREES).to_f
  end

  # Checks if a relative bearing (0..360, clockwise from bow) is inside the weapon's arc
  def in_firing_arc?(relative_bearing)
    return true if swivel?

    center = FACING_CENTER_ANGLES[facing]
    return false unless center

    half_arc = firing_arc_degrees / 2.0
    shortest_angular_distance(relative_bearing.to_f, center) <= half_arc
  end

  # Pass the target's relative bearing (:port, :starboard, :bow, :stern)
  def can_fire_at?(target_bearing)
    return false if destroyed?
    return true if swivel?

    facing == target_bearing.to_s.downcase
  end

  def facing_label
    facing == "swivel" ? "Swivel (360°)" : facing.capitalize
  end

  # D&D 3.5e DMG / Stormwrack Ship-Mounted Siege Engines
  SRD_CATALOG = [
    {
      name: "Light Ballista",
      mount_type: "Light",
      facing: "swivel",
      damage: "3d8",
      critical: "19-20/x2",
      range_increment: "120 ft.",
      crew_required: 1,
      reload_actions: 3,
      max_hp: 50,
      hardness: 5,
      ammo_count: 20,
      cost: 500.0,
      notes: "Huge crossbow on pintle mount; uses Profession (siege engineer) or ranged attack (-4 nonproficient)."
    },
    {
      name: "Springal (Arrow Volley)",
      mount_type: "Light",
      facing: "swivel",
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
      facing: "swivel",
      damage: "4d6",
      critical: "20/x2",
      range_increment: "150 ft. (100 ft. min)",
      crew_required: 2,
      reload_actions: 5,
      max_hp: 50,
      hardness: 5,
      ammo_count: 15,
      cost: 550.0,
      notes: "Indirect fire (DC 15 attack roll to hit square); deals crushing stone or alchemical fire damage."
    },
    {
      name: "Heavy Ballista",
      mount_type: "Heavy",
      facing: "swivel",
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
      facing: "swivel",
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
      facing: "port",
      damage: "6d8",
      critical: "20/x3",
      range_increment: "150 ft.",
      crew_required: 3,
      reload_actions: 5,
      max_hp: 90,
      hardness: 10,
      ammo_count: 20,
      cost: 3000.0,
      notes: "Gunpowder/alchemical cannon (DMG Renaissance/Stormwrack variant); requires 1 keg powder + shot."
    },
    {
      name: "Great Bombard (Heavy Cannon)",
      mount_type: "Heavy",
      facing: "port",
      damage: "6d10",
      critical: "20/x3",
      range_increment: "200 ft.",
      crew_required: 4,
      reload_actions: 9,
      max_hp: 90,
      hardness: 10,
      ammo_count: 20,
      cost: 8000.0,
      notes: "Gunpowder/alchemical cannon (DMG Renaissance/Stormwrack variant); requires 1 keg powder + shot."
    }
  ].freeze

  PROFILE_ALIASES = {
    "light_ballista" => "ballista"
  }.freeze

  RELOAD_PROFILES = {
    "ballista" => {
      label: "Ballista",
      typical_crew: 1,
      steps: [
        { key: :wind_half, label: "Wind to half-cock", rounds: 1, skill: :strength, dc: 10 },
        { key: :wind_full, label: "Wind to full-cock", rounds: 1, skill: :strength, dc: 10 },
        { key: :load_bolt, label: "Load bolt",         rounds: 1, skill: nil,       dc: nil }
      ]
    },
    "heavy_ballista" => {
      label: "Heavy Ballista",
      typical_crew: 3,
      steps: [
        { key: :wind_half, label: "Wind to half-cock", rounds: 1, skill: :strength, dc: 10 },
        { key: :wind_full, label: "Wind to full-cock", rounds: 2, skill: :strength, dc: 12 },
        { key: :load_bolt, label: "Load heavy bolt",   rounds: 1, skill: nil,       dc: nil }
      ]
    },
    "springal" => {
      label: "Springal",
      typical_crew: 2,
      steps: [
        { key: :wind_half,  label: "Tension torsion arms", rounds: 1, skill: :strength,       dc: 10 },
        { key: :wind_full,  label: "Lock trigger frame",   rounds: 1, skill: :strength,       dc: 10 },
        { key: :load_darts, label: "Load dart rack",       rounds: 1, skill: :siege_engineer, dc: 12 },
        { key: :aim,        label: "Aim cone",             rounds: 1, skill: nil,             dc: nil }
      ]
    },
    "light_catapult" => {
      label: "Light Catapult",
      typical_crew: 2,
      steps: [
        { key: :wind_half,  label: "Wind to half-cock", rounds: 1, skill: :strength,       dc: 10 },
        { key: :wind_full,  label: "Wind to full-cock", rounds: 1, skill: :strength,       dc: 10 },
        { key: :load_stone, label: "Load stone",        rounds: 1, skill: :siege_engineer, dc: 15 },
        { key: :aim,        label: "Aim",               rounds: 2, skill: nil,             dc: nil }
      ]
    },
    "heavy_catapult" => {
      label: "Heavy Catapult",
      typical_crew: 4,
      steps: [
        { key: :wind_half,  label: "Wind to half-cock", rounds: 1, skill: :strength,       dc: 12 },
        { key: :wind_full,  label: "Wind to full-cock", rounds: 1, skill: :strength,       dc: 12 },
        { key: :load_stone, label: "Load heavy stone",  rounds: 1, skill: :siege_engineer, dc: 15 },
        { key: :aim,        label: "Aim",               rounds: 2, skill: nil,             dc: nil }
      ]
    },
    "light_bombard" => {
      label: "Light Bombard",
      typical_crew: 4,
      steps: [
        { key: :swab,   label: "Swab out bore",       rounds: 1, skill: :siege_engineer, dc: 10 },
        { key: :powder, label: "Load powder and wad", rounds: 1, skill: :siege_engineer, dc: 15 },
        { key: :shot,   label: "Load stone shot",     rounds: 1, skill: :strength,       dc: 10 },
        { key: :tamp,   label: "Tamp the shot",       rounds: 1, skill: :strength,       dc: 10 },
        { key: :aim,    label: "Aim",                 rounds: 1, skill: nil,             dc: nil }
      ]
    },
    "great_bombard" => {
      label: "Great Bombard",
      typical_crew: 4,
      steps: [
        { key: :swab,   label: "Swab out bore",       rounds: 1, skill: :siege_engineer, dc: 10 },
        { key: :powder, label: "Load powder and wad", rounds: 2, skill: :siege_engineer, dc: 15 },
        { key: :shot,   label: "Load stone shot",     rounds: 2, skill: :strength,       dc: 10 },
        { key: :tamp,   label: "Tamp the shot",       rounds: 2, skill: :strength,       dc: 10 },
        { key: :aim,    label: "Aim",                 rounds: 2, skill: nil,             dc: nil }
      ]
    }
  }.freeze

  def profile
    base_name = name.to_s.sub(/\s*\(.*?\)\s*\z/, "")
    key = base_name.parameterize(separator: "_")
    resolved_key = RELOAD_PROFILES.key?(key) ? key : PROFILE_ALIASES[key]

    RELOAD_PROFILES[resolved_key] || {
      label: name.presence || "Siege Weapon",
      typical_crew: crew_required.to_i,
      steps: [ { key: :reload, label: "Reload", rounds: [ reload_actions.to_i, 1 ].max, skill: nil, dc: nil } ]
    }
  end

  def steps
    profile[:steps]
  end

  def current_step
    steps[reload_step_index]
  end

  def ready_to_fire?
    reload_step_index >= steps.length
  end

  # D&D 3.5 Aid Another grants +2 per helper who beats DC 10
  def max_aid_another_bonus
    helpers = [ assigned_crew_count - 1, 0 ].max
    helpers * 2
  end

  def rounds_remaining
    return 0 if ready_to_fire?

    remaining = steps[reload_step_index..].sum { |step| step[:rounds] }
    remaining - reload_step_rounds
  end

  def undercrewed?
    assigned_crew_count < profile[:typical_crew]
  end

  def advance_reload!(check_passed: true)
    return false if ready_to_fire? || !check_passed

    next_rounds = reload_step_rounds + 1
    if next_rounds >= current_step[:rounds]
      update!(reload_step_index: reload_step_index + 1, reload_step_rounds: 0)
    else
      update!(reload_step_rounds: next_rounds)
    end
    true
  end

  def sync_assigned_crew_count!
    update_column(:assigned_crew_count, assigned_npcs.count)
  end

  def attempt_reload_step!(npc)
    raise "Weapon is already ready to fire." if ready_to_fire?
    raise "Assign this NPC to #{name} first." unless npc && npc.vehicle_weapon_id == id

    step = current_step
    dc = step[:dc]

    if dc.nil?
      advance_reload!(check_passed: true)
      return {
        passed: true,
        npc_name: npc.name,
        step_label: step[:label],
        skill: nil,
        dc: nil,
        d20: nil,
        modifier: 0,
        aid_bonus: 0,
        aid_rolls: [],
        total: nil,
        message: "#{npc.name} completed #{step[:label]} (no check required)."
      }
    end

    aid_rolls = []
    other_npcs = assigned_npcs.where.not(id: npc.id).order(:name).to_a

    other_npcs.each do |helper|
      helper_mod = helper.reload_modifier_for(step[:skill])
      helper_d20 = rand(1..20)
      helper_total = helper_d20 + helper_mod
      aid_rolls << {
        name: helper.name,
        d20: helper_d20,
        modifier: helper_mod,
        total: helper_total,
        helped: helper_total >= 10
      }
    end

    extra_helpers = [ (assigned_crew_count - 1) - other_npcs.length, 0 ].max
    extra_helpers.times do |idx|
      helper_d20 = rand(1..20)
      aid_rolls << {
        name: "Crew ##{idx + 1}",
        d20: helper_d20,
        modifier: 0,
        total: helper_d20,
        helped: helper_d20 >= 10
      }
    end

    aid_succeeded = aid_rolls.count { |r| r[:helped] }
    aid_bonus = aid_succeeded * 2

    modifier = npc.reload_modifier_for(step[:skill])
    d20 = rand(1..20)
    total = d20 + modifier + aid_bonus
    passed = total >= dc

    advance_reload!(check_passed: true) if passed

    skill_label = step[:skill] == :siege_engineer ? "Profession (siege engineer)" : step[:skill].to_s.humanize
    mod_str = modifier >= 0 ? "+ #{modifier}" : "- #{modifier.abs}"
    aid_str = aid_rolls.any? ? " + #{aid_bonus} Aid (#{aid_succeeded}/#{aid_rolls.length} hit DC 10)" : ""
    outcome = passed ? "PASSED" : "FAILED"

    {
      passed: passed,
      npc_name: npc.name,
      step_label: step[:label],
      skill: step[:skill],
      dc: dc,
      d20: d20,
      modifier: modifier,
      aid_bonus: aid_bonus,
      aid_rolls: aid_rolls,
      total: total,
      message: "#{npc.name} #{outcome} #{step[:label]} (#{skill_label}): d20 (#{d20}) #{mod_str}#{aid_str} = #{total} vs DC #{dc}."
    }
  end

  def fire!
    raise "Weapon still reloading (#{current_step[:label]})" unless ready_to_fire?

    update!(reload_step_index: 0, reload_step_rounds: 0)
  end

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

  def shortest_angular_distance(angle_a, angle_b)
    diff = (angle_a - angle_b) % 360.0
    diff > 180.0 ? 360.0 - diff : diff
  end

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
