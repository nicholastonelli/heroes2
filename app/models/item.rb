class Item < ApplicationRecord
  has_many :character_items, dependent: :restrict_with_error
  validates :name, presence: true

  def shield?
    Array(base_modifiers).any? { |m| m["stat"] == "armor_class" && m["type"] == "shield" }
  end
end