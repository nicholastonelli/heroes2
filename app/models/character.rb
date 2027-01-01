class Character < ApplicationRecord
  STACKABLE_BONUS_TYPES = %w[dodge circumstance racial untyped].freeze

  belongs_to :user, optional: true
  belongs_to :race, optional: true
  has_many :character_items, dependent: :destroy
  has_many :items, through: :character_items
  has_many :character_slots, dependent: :destroy
  has_many :slot_types, through: :character_slots
  has_many :equipped_character_items, through: :character_slots, source: :character_item
  has_many :character_feats, dependent: :destroy
  has_many :feats, through: :character_feats
  has_many :loadouts, dependent: :destroy
  has_many :character_assets, dependent: :destroy
  has_many :vehicles, dependent: :destroy
  has_many :npcs, dependent: :destroy

  has_many :character_class_levels, as: :owner, dependent: :destroy
  has_many :character_classes, through: :character_class_levels

  after_create :initialize_default_slots

  # Official D&D 3.5e SRD Carrying Capacity (Max Light, Max Medium, Max Heavy in lbs for Medium bipeds)
  SRD_CARRYING_CAPACITY = {
    1  => [ 3, 6, 10 ],
    2  => [ 6, 13, 20 ],
    3  => [ 10, 20, 30 ],
    4  => [ 13, 26, 40 ],
    5  => [ 16, 33, 50 ],
    6  => [ 20, 40, 60 ],
    7  => [ 23, 46, 70 ],
    8  => [ 26, 53, 80 ],
    9  => [ 30, 60, 90 ],
    10 => [ 33, 66, 100 ],
    11 => [ 38, 76, 115 ],
    12 => [ 43, 86, 130 ],
    13 => [ 50, 100, 150 ],
    14 => [ 58, 116, 175 ],
    15 => [ 66, 133, 200 ],
    16 => [ 76, 153, 230 ],
    17 => [ 86, 173, 260 ],
    18 => [ 100, 200, 300 ],
    19 => [ 116, 233, 350 ],
    20 => [ 133, 266, 400 ],
    21 => [ 153, 306, 460 ],
    22 => [ 173, 346, 520 ],
    23 => [ 200, 400, 600 ],
    24 => [ 233, 466, 700 ],
    25 => [ 266, 533, 800 ],
    26 => [ 306, 613, 920 ],
    27 => [ 346, 693, 1040 ],
    28 => [ 400, 800, 1200 ],
    29 => [ 466, 933, 1400 ]
  }.freeze

  SIZE_CARRY_MULTIPLIERS = {
    "Fine"       => 0.125,
    "Diminutive" => 0.25,
    "Tiny"       => 0.5,
    "Small"      => 0.75,
    "Medium"     => 1.0,
    "Large"      => 2.0,
    "Huge"       => 4.0,
    "Gargantuan" => 8.0,
    "Colossal"   => 16.0
  }.freeze

  def size_and_type
    race ? race.size_and_type_label : "Medium Humanoid"
  end

  def size_mod
    race ? race.size_mod : 0
  end

  def grapple_size_mod
    race ? race.grapple_size_mod : 0
  end

  def hide_size_mod
    race ? race.hide_size_mod : 0
  end

  def base_land_speed
    race ? race.base_speed : 30
  end

  def racial_modifiers
    race ? Array(race.modifiers) : []
  end

  def total_level
    character_class_levels.any? ? character_class_levels.sum(:level) : level.to_i
  end

  def total_bab
    if character_class_levels.any?
      character_class_levels.includes(:character_class).sum(&:bab_contribution)
    else
      bab.to_i
    end
  end

  def base_fortitude
    if character_class_levels.any?
      character_class_levels.includes(:character_class).sum(&:fort_contribution)
    else
      fortitude.to_i
    end
  end

  def base_reflex
    if character_class_levels.any?
      character_class_levels.includes(:character_class).sum(&:ref_contribution)
    else
      reflex.to_i
    end
  end

  def base_will
    if character_class_levels.any?
      character_class_levels.includes(:character_class).sum(&:will_contribution)
    else
      will.to_i
    end
  end

  # e.g. "Rogue 5 / Dervish 2" (or "Commoner 1" if none assigned yet)
  def class_summary
    levels = character_class_levels.includes(:character_class).order(:id)
    return "Level #{level.to_i}" if levels.empty?

    levels.map { |ccl| "#{ccl.name} #{ccl.level}" }.join(" / ")
  end

  # e.g. "5d6 + 2d10" across multiclasses (falls back to "#{level}d6")
  def hit_dice_summary
    levels = character_class_levels.includes(:character_class).order(:id)
    return "#{level.to_i}d6" if levels.empty?

    levels.map { |ccl| "#{ccl.level}d#{ccl.hit_die}" }.join(" + ")
  end

  # Collects all unlocked class features across all classes (plus Favored Enemy choices)
  def active_class_features
    character_class_levels.includes(:character_class).flat_map do |ccl|
      base_features = ccl.unlocked_features.map do |feat_hash|
        feat_hash.merge("source" => "#{ccl.name} #{ccl.level}")
      end

      choice_features = Array(ccl.choices).map do |choice|
        choice.merge("source" => "#{ccl.name} #{ccl.level}")
      end

      base_features + choice_features
    end
  end

  def gear_weight_lbs
    character_items.includes(:item).sum do |ci|
      (ci.item&.try(:weight).to_f) * ci.quantity.to_i
    end
  end

  def total_carried_weight_lbs
    gear_weight_lbs + carried_coin_weight_lbs
  end

  def carrying_capacity
    str_score = (try(:strength) || try(:str) || 10).to_i
    str_score = 1 if str_score < 1

    if str_score <= 29
      base_limits = SRD_CARRYING_CAPACITY[str_score]
    else
      # SRD Tremendous Strength: match ones digit in 20..29 and multiply by 4 per +10 STR
      base_str = 20 + (str_score % 10)
      multiplier = 4**((str_score - base_str) / 10)
      base_limits = SRD_CARRYING_CAPACITY[base_str].map { |v| v * multiplier }
    end

    size_name = (try(:size).presence || "Medium").to_s.titleize
    size_mult = SIZE_CARRY_MULTIPLIERS.fetch(size_name, 1.0)

    {
      light:  (base_limits[0] * size_mult).round(1),
      medium: (base_limits[1] * size_mult).round(1),
      heavy:  (base_limits[2] * size_mult).round(1)
    }
  end

  def encumbrance_status
    weight = total_carried_weight_lbs
    limits = carrying_capacity

    if weight <= limits[:light]
      {
        label: "Light Load",
        badge_class: "bg-emerald-50 text-emerald-700 border-emerald-200",
        penalties: "No encumbrance penalties"
      }
    elsif weight <= limits[:medium]
      {
        label: "Medium Load",
        badge_class: "bg-amber-50 text-amber-800 border-amber-200",
        penalties: "Max Dex +3, Check Penalty -3, Speed reduced, Run x4"
      }
    elsif weight <= limits[:heavy]
      {
        label: "Heavy Load",
        badge_class: "bg-orange-50 text-orange-800 border-orange-200",
        penalties: "Max Dex +1, Check Penalty -6, Speed reduced, Run x3"
      }
    else
      {
        label: "Overloaded",
        badge_class: "bg-red-50 text-red-700 border-red-200",
        penalties: "Exceeds max heavy load (staggered / 5 ft. step only)"
      }
    end
  end

  # D&D 3.5e SRD Encumbrance Penalty Values by Load Tier
  def encumbrance_penalties
    weight = total_carried_weight_lbs
    limits = carrying_capacity

    if weight <= limits[:light]
      {
        tier: :light,
        label: "Light Load",
        max_dex: nil,      # No cap
        acp: 0,
        speed_30: 30,
        speed_20: 20,
        run_mult: 4
      }
    elsif weight <= limits[:medium]
      {
        tier: :medium,
        label: "Medium Load",
        max_dex: 3,
        acp: -3,
        speed_30: 20,
        speed_20: 15,
        run_mult: 4
      }
    elsif weight <= limits[:heavy]
      {
        tier: :heavy,
        label: "Heavy Load",
        max_dex: 1,
        acp: -6,
        speed_30: 20,
        speed_20: 15,
        run_mult: 3
      }
    else
      {
        tier: :overloaded,
        label: "Overloaded",
        max_dex: 0,
        acp: -6,
        speed_30: 5,
        speed_20: 5,
        run_mult: 0
      }
    end
  end

  # Adjusted base land speed accounting for Medium/Heavy load (SRD Table 9-2)
  def encumbered_speed
    base = base_land_speed
    return base if encumbrance_penalties[:tier] == :light
    return base if racial_modifiers.any? { |m| m["stat"] == "ignore_encumbrance_speed" }

    # Standard D&D 3.5e speed reduction table (30 ft -> 20 ft, 20 ft -> 15 ft, otherwise ~2/3 rounded down to 5 ft)
    case base
    when 30 then 20
    when 20 then 15
    when 40 then 30
    when 50 then 35
    when 60 then 40
    else ((base * 2.0 / 3.0) / 5.0).floor * 5
    end
  end

  def assets_total_value
    character_assets.sum("quantity * unit_value").to_d
  end

  # Carried coin on person (counts toward encumbrance: 50 coins = 1 lb)
  def carried_coin_gp
    gold.to_f
  end

  def carried_coin_weight_lbs
    gold.to_f / 50.0
  end

  def total_carried_weight_lbs
    gear_weight = character_items.includes(:item).sum do |ci|
      (ci.item&.try(:weight).to_f) * ci.quantity.to_i
    end
    gear_weight + carried_coin_weight_lbs
  end

  # Stored liquid wealth in banks, vaults, or treasuries (0 lbs carried)
  def treasury_gp
    character_assets.where(category: "Treasury & Banking").sum("quantity * unit_value").to_f
  end

  # Non-liquid assets (strongholds, mounts, vehicles, trade goods)
  def property_assets_gp
    character_assets.where.not(category: "Treasury & Banking").sum("quantity * unit_value").to_f
  end

  # Total liquid cash (Purse + Treasury)
  def total_liquid_wealth_gp
    carried_coin_gp + treasury_gp
  end

  def vehicles_gp
    vehicles.sum(:cost).to_f
  end

  # Everything owned (Purse + Treasury + Property)
  def total_net_worth_gp
    carried_coin_gp + treasury_gp + property_assets_gp + vehicles_gp
  end

  def backpack_items
    character_items.where.missing(:character_slot)
  end

  def equipment_bonus_for(stat_name)
    matching_mods = equipped_character_items
                      .includes(:item)
                      .flat_map(&:effective_modifiers)
                      .select { |mod| mod["stat"] == stat_name.to_s }

    matching_mods.group_by { |mod| mod["type"].presence || "untyped" }.sum do |bonus_type, mods|
      values = mods.map { |m| m["value"].to_i }
      STACKABLE_BONUS_TYPES.include?(bonus_type) ? values.sum : values.max
    end
  end

  private

  def initialize_default_slots
    SlotType.find_each do |slot_type|
      character_slots.create!(slot_type: slot_type)
    end
  end
end
