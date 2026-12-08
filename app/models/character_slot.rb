class CharacterSlot < ApplicationRecord
  belongs_to :character
  belongs_to :slot_type
  belongs_to :character_item
end
