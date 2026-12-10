# app/models/user.rb
class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :characters, dependent: :nullify

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  ROLES = %w[player dm].freeze
  validates :role, inclusion: { in: ROLES }

  def dm?
    role == "dm"
  end

  def player?
    role == "player"
  end

  # DMs can manage any character; players can manage their own characters (or unclaimed ones)
  def can_manage_character?(character)
    dm? || character.user_id == id || character.user_id.nil?
  end

  # Only DMs can create/edit/delete global SRD Items, Special Abilities, and Slot Types
  def can_edit_rulebook?
    dm?
  end
end
