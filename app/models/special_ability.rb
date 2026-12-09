class SpecialAbility < ApplicationRecord
  has_many :character_item_special_abilities, dependent: :restrict_with_error
  has_many :character_items, through: :character_item_special_abilities

  validates :name, presence: true, uniqueness: true
  validates :category, presence: true
  validates :bonus_equivalent, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }
end