class CharacterClass < ApplicationRecord
  BAB_PROGRESSIONS  = %w[full three_quarters half].freeze
  SAVE_PROGRESSIONS = %w[good poor].freeze
  CATEGORIES        = %w[Base Prestige NPC].freeze

  has_many :character_class_levels, dependent: :restrict_with_error
  has_many :characters, through: :character_class_levels, source: :owner, source_type: "Character"
  has_many :npcs, through: :character_class_levels, source: :owner, source_type: "Npc"

  validates :name, presence: true, uniqueness: true
  validates :key, presence: true, uniqueness: true
  validates :category, inclusion: { in: CATEGORIES }
  validates :bab_progression, inclusion: { in: BAB_PROGRESSIONS }
  validates :fort_progression, :ref_progression, :will_progression, inclusion: { in: SAVE_PROGRESSIONS }
  validates :hit_die, numericality: { only_integer: true, greater_than: 0 }
  validates :skill_points_per_level, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  def bab_at(lvl)
    n = lvl.to_i
    return 0 if n <= 0

    case bab_progression
    when "full"           then n
    when "three_quarters" then (n * 3) / 4
    when "half"           then n / 2
    else 0
    end
  end

  def save_at(progression, lvl)
    n = lvl.to_i
    return 0 if n <= 0

    progression == "good" ? (2 + (n / 2)) : (n / 3)
  end

  def fort_at(lvl) = save_at(fort_progression, lvl)
  def ref_at(lvl)  = save_at(ref_progression, lvl)
  def will_at(lvl) = save_at(will_progression, lvl)

  def unlocked_features_at(lvl)
    n = lvl.to_i
    Array(features).select { |f| f["level"].to_i <= n }
  end
end
