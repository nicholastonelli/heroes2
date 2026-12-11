class Feat < ApplicationRecord
  has_many :character_feats, dependent: :restrict_with_error
  has_many :characters, through: :character_feats

  validates :name, presence: true, uniqueness: true
  validates :category, presence: true
end
