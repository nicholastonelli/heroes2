class Item < ApplicationRecord
  has_many :character_items, dependent: :restrict_with_error
  validates :name, presence: true

  def shield?
    Array(base_modifiers).any? { |m| m["stat"] == "armor_class" && m["type"] == "shield" }
  end

  def formatted_cost
    return "0 gp" if cost.to_f.zero?
    cost % 1 == 0 ? "#{cost.to_i.to_s.reverse.gsub(/(\d{3})(?=\d)/, '\\1,').reverse} gp" : "#{cost} gp"
  end
end