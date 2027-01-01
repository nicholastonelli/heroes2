class Race < ApplicationRecord
  SIZES = %w[Fine Diminutive Tiny Small Medium Large Huge Gargantuan Colossal].freeze

  SIZE_ATTACK_AC_MODS = {
    "Fine" => 8, "Diminutive" => 4, "Tiny" => 2, "Small" => 1,
    "Medium" => 0,
    "Large" => -1, "Huge" => -2, "Gargantuan" => -4, "Colossal" => -8
  }.freeze

  SIZE_GRAPPLE_MODS = {
    "Fine" => -16, "Diminutive" => -12, "Tiny" => -8, "Small" => -4,
    "Medium" => 0,
    "Large" => 4, "Huge" => 8, "Gargantuan" => 12, "Colossal" => 16
  }.freeze

  SIZE_HIDE_MODS = {
    "Fine" => 16, "Diminutive" => 12, "Tiny" => 8, "Small" => 4,
    "Medium" => 0,
    "Large" => -4, "Huge" => -8, "Gargantuan" => -12, "Colossal" => -16
  }.freeze

  has_many :characters, dependent: :nullify
  scope :by_source, ->(book) { where(source_book: book) }

  validates :name, presence: true, uniqueness: true
  validates :key, presence: true, uniqueness: true
  validates :size, inclusion: { in: SIZES }
  validates :base_speed, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  scope :ordered_for_select, -> {
    order(
      Arel.sql("CASE WHEN source_book = 'Player''s Handbook' THEN 0 ELSE 1 END"),
      :source_book,
      :name
    )
  }

  def display_name
    level_adjustment.positive? ? "#{name} (+#{level_adjustment} LA)" : name
  end

  def size_and_type_label
    "#{size} #{creature_type}"
  end

  def self.grouped_by_source
    ordered_for_select.group_by(&:source_book).transform_values do |races|
      races.map { |race| [ race.display_name, race.id ] }
    end
  end

  def size_mod         = SIZE_ATTACK_AC_MODS.fetch(size, 0)
  def grapple_size_mod = SIZE_GRAPPLE_MODS.fetch(size, 0)
  def hide_size_mod    = SIZE_HIDE_MODS.fetch(size, 0)
end
