class CharacterItemSpecialAbility < ApplicationRecord
  belongs_to :character_item
  belongs_to :special_ability

  validates :special_ability_id, uniqueness: { scope: :character_item_id }
  validate :weapon_has_enhancement_bonus

  private

  def weapon_has_enhancement_bonus
    return unless special_ability && character_item
    return if special_ability.bonus_equivalent.to_i == 0 # Non-magical qualities (e.g., Masterwork/Serrated) allowed

    if character_item.enhancement_bonus < 1
      errors.add(:base, "A weapon must have at least a +1 enhancement bonus before adding magical special abilities")
    end
  end
end