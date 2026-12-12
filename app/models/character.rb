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
