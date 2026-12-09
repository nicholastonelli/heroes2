class CharacterItem < ApplicationRecord
  belongs_to :character
  belongs_to :item
  has_one :character_slot, dependent: :nullify
  has_many :loadout_slots, dependent: :nullify

  delegate :slot_category, :description, to: :item

  def display_name
    custom_name.presence || item.name
  end

  def equipped?
    character_slot.present?
  end

  def effective_modifiers
    Array(item.base_modifiers) + Array(custom_modifiers)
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
