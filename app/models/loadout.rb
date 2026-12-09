class Loadout < ApplicationRecord
  belongs_to :character
  has_many :loadout_slots, dependent: :destroy

  validates :name, presence: true, uniqueness: { scope: :character_id }

  def save_current_gear!
    transaction do
      loadout_slots.destroy_all
      character.character_slots.each do |char_slot|
        loadout_slots.create!(
          slot_type_id: char_slot.slot_type_id,
          character_item_id: char_slot.character_item_id
        )
      end
    end
  end

  def equip!
    transaction do
      character.character_slots.update_all(character_item_id: nil)

      loadout_slots.includes(:character_item).each do |saved_slot|
        next if saved_slot.character_item.nil?

        active_slot = character.character_slots.find_by!(slot_type_id: saved_slot.slot_type_id)
        active_slot.update!(character_item_id: saved_slot.character_item_id)
      end
    end
  end
end
