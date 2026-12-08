class LoadoutSlot < ApplicationRecord
  belongs_to :loadout
  belongs_to :slot_type
  belongs_to :character_item, optional: true
end