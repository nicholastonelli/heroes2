class Loadout < ApplicationRecord
  belongs_to :character
  has_many :loadout_slots, dependent: :destroy
  validates :name, presence: true, uniqueness: { scope: :character_id }
end