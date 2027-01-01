class CharacterClassLevel < ApplicationRecord
  belongs_to :owner, polymorphic: true
  belongs_to :character_class

  validates :level, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 20 }
  validates :character_class_id, uniqueness: {
    scope: [ :owner_type, :owner_id ],
    message: "is already assigned"
  }

  delegate :name, :key, :category, :hit_die, to: :character_class

  def bab_contribution  = character_class.bab_at(level)
  def fort_contribution = character_class.fort_at(level)
  def ref_contribution  = character_class.ref_at(level)
  def will_contribution = character_class.will_at(level)

  def unlocked_features
    character_class.unlocked_features_at(level)
  end
end
