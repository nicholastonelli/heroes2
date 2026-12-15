class CharacterItem < ApplicationRecord
  belongs_to :character
  belongs_to :item
  has_one :character_slot, dependent: :nullify
  has_many :loadout_slots, dependent: :nullify

  has_many :character_item_special_abilities, dependent: :destroy
  has_many :special_abilities, through: :character_item_special_abilities

  delegate :slot_category, :description, to: :item

  def enhancement_bonus
    Array(custom_modifiers)
      .select { |m| %w[enhancement armor_enhancement shield_enhancement].include?(m["type"]) }
      .map { |m| m["value"].to_i }
      .max || 0
  end

  def gear_type
    return "shield" if item.shield?
    return "armor" if slot_category == "body"
    return "weapon" if slot_category == "weapon"
    nil
  end

  def unit_cost
    return cost if cost.present?

    base = item.cost.to_d
    eff_bonus = effective_bonus_equivalent

    if eff_bonus > 0 && gear_type.present?
      multiplier = gear_type == "weapon" ? 2000 : 1000
      masterwork_fee = gear_type == "weapon" ? 300 : 150
      base + masterwork_fee + (eff_bonus**2 * multiplier)
    else
      base
    end
  end

  def total_cost
    unit_cost * [ quantity.to_i, 1 ].max
  end

  def formatted_cost
    val = total_cost
    return "0 gp" if val.to_f.zero?
    val % 1 == 0 ? "#{val.to_i.to_s.reverse.gsub(/(\d{3})(?=\d)/, '\\1,').reverse} gp" : "#{val} gp"
  end

  def effective_bonus_equivalent
    enhancement_bonus + special_abilities.sum(:bonus_equivalent)
  end

  def display_name
    return custom_name if custom_name.present?

    base = enhancement_bonus > 0 ? "#{item.name} +#{enhancement_bonus}" : item.name
    if special_abilities.any?
      "#{base} (#{special_abilities.pluck(:name).join(' ')})"
    else
      base
    end
  end

  def equipped?
    character_slot.present?
  end

  def effective_modifiers
    Array(item.base_modifiers) + Array(custom_modifiers)
  end

  def effective_modifiers
    ability_mods = special_abilities.flat_map { |sa| Array(sa.modifiers) }
    Array(item.base_modifiers) + Array(custom_modifiers) + ability_mods
  end

  def two_handed?
    effective_modifiers.any? { |m| m["stat"] == "twoHanded" && m["value"] == true }
  end

  def consumable?
    slot_category.nil? && (quantity.to_i > 0 || charges.to_i > 0)
  end

  def consume!
    if charges.present? && charges > 1
      update!(charges: charges - 1)
    elsif quantity.to_i > 1
      update!(quantity: quantity - 1)
    else
      destroy!
    end
  end
end
