class CharacterItemSpecialAbility < ApplicationRecord
  belongs_to :character_item
  belongs_to :special_ability

  validates :special_ability_id, uniqueness: { scope: :character_item_id }
  validate :category_matches_item
  validate :item_has_enhancement_bonus

  private

  def category_matches_item
    return unless special_ability && character_item

    if special_ability.category != character_item.gear_type
      errors.add(:special_ability, "is for #{special_ability.category}s and cannot be added to this item")
    end
  end

  def item_has_enhancement_bonus
    return unless special_ability && character_item
    return if special_ability.bonus_equivalent.to_i == 0

    if character_item.enhancement_bonus < 1
      errors.add(:base, "Gear must have at least a +1 enhancement bonus before adding magical special abilities")
    end
  end
end