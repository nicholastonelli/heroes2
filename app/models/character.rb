class Character < ApplicationRecord
  STACKABLE_BONUS_TYPES = %w[dodge circumstance racial untyped].freeze

  belongs_to :user, optional: true
  has_many :character_items, dependent: :destroy
  has_many :items, through: :character_items
  has_many :character_slots, dependent: :destroy
  has_many :slot_types, through: :character_slots
  has_many :equipped_character_items, through: :character_slots, source: :character_item
  has_many :character_feats, dependent: :destroy
  has_many :feats, through: :character_feats
  has_many :loadouts, dependent: :destroy
  has_many :character_assets, dependent: :destroy


  after_create :initialize_default_slots

  def assets_total_value
    character_assets.sum("quantity * unit_value").to_d
  end

  # Carried coin on person (counts toward encumbrance: 50 coins = 1 lb)
  # Adjust column names below if yours differ (e.g., pp, gp, sp, cp)
  def carried_coin_gp
    gold.to_f
  end

  def carried_coin_weight_lbs
    gold.to_f / 50.0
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

  # Everything owned (Purse + Treasury + Property)
  def total_net_worth_gp
    carried_coin_gp + treasury_gp + property_assets_gp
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
