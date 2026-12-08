class CharacterSlot < ApplicationRecord
  belongs_to :character
  belongs_to :slot_type
  belongs_to :character_item, optional: true

  validates :slot_type_id, uniqueness: { scope: :character_id }
  validates :character_item_id, uniqueness: true, allow_nil: true
  validate :cannot_equip_two_handed_in_offhand
  validate :cannot_equip_offhand_while_two_handed_equipped

  after_save :clear_offhand_if_two_handed_equipped

  private

  def cannot_equip_two_handed_in_offhand
    return if character_item.nil?

    if slot_type.name == "Offhand" && character_item.two_handed?
      errors.add(:character_item, "is two-handed and cannot be equipped in the Offhand slot")
    end
  end

  def cannot_equip_offhand_while_two_handed_equipped
    return if character_item.nil? || slot_type.name != "Offhand"

    primary_slot = character.character_slots.joins(:slot_type).find_by(slot_types: { name: "Primary Hand" })
    if primary_slot&.character_item&.two_handed?
      errors.add(:character_item, "cannot be equipped while wielding a two-handed weapon")
    end
  end

  def clear_offhand_if_two_handed_equipped
    return unless saved_change_to_character_item_id?
    return unless slot_type.name == "Primary Hand" && character_item&.two_handed?

    offhand_slot = character.character_slots.joins(:slot_type).find_by(slot_types: { name: "Offhand" })
    offhand_slot&.update_column(:character_item_id, nil)
  end
end
