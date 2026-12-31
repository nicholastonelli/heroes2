class CharacterFeat < ApplicationRecord
  belongs_to :character
  belongs_to :feat

  validates :feat_id, uniqueness: {
    scope: [ :character_id, :notes ],
    message: "has already been learned with those notes"
  }
end
