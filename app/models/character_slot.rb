class CharacterSlot < ApplicationRecord
  belongs_to :character
  belongs_to :slot_type
  belongs_to :character_item, optional: true

  validates :slot_type_id, uniqueness: { scope: :character_id }
  validates :character_item_id, uniqueness: true, allow_nil: true
end