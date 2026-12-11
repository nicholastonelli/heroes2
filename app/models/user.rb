# app/models/user.rb
class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :characters, dependent: :nullify

  normalizes :email_address, with: ->(e) { e.strip.downcase }
  normalizes :username, with: ->(u) { u.strip }

  ROLES = %w[player dm].freeze
  validates :role, inclusion: { in: ROLES }
  validates :username, presence: true,
                       uniqueness: { case_sensitive: false },
                       length: { minimum: 3, maximum: 24 },
                       format: { with: /\A[a-zA-Z0-9_]+\z/, message: "only allows letters, numbers, and underscores" }

  def display_name
    username.presence || email_address
  end

  def dm?
    role == "dm"
  end

  def player?
    role == "player"
  end

  # DMs can manage any character; players can manage their own characters (or unclaimed ones)
  def can_manage_character?(character)
    dm? || character.user_id == id
  end

  # Only DMs can create/edit/delete global SRD Items, Special Abilities, and Slot Types
  def can_edit_rulebook?
    dm?
  end

  def self.find_by_login(login_input)
    identifier = login_input.to_s.strip
    return nil if identifier.blank?

    where("LOWER(email_address) = :val OR LOWER(username) = :val", val: identifier.downcase).first
  end
end
