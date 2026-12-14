class Npc < ApplicationRecord
  belongs_to :character
  belongs_to :vehicle, optional: true

  CATEGORIES = [ "Sailors & Deckhands", "Ship's Officers", "Marines & Siege Crew", "Specialists", "Organization & Retainers" ].freeze
  ASSIGNMENT_STATUSES = [ "Aboard Ship", "Deployed to Battle", "Organization Duty", "On Shore / Leave" ].freeze

  validates :name, presence: true
  validates :role_name, presence: true
  validates :daily_wage_gp, numericality: { greater_than_or_equal_to: 0 }

  scope :aboard, -> { where(assignment_status: "Aboard Ship").where.not(vehicle_id: nil) }
  scope :unassigned_or_away, -> { where(vehicle_id: nil).or(where.not(assignment_status: "Aboard Ship")) }

   before_validation :sync_initial_hp, on: :create
  after_commit :sync_vehicle_complements

  # D&D 3.5e Stormwrack / DMG Crew & Hireling Wage Presets
  STORMWRACK_ROLES = [
    { role_name: "Landsman / Oarsman (Unskilled)", category: "Sailors & Deckhands", race_class: "Human Commoner 1", daily_wage_gp: 0.10, skill_summary: "Profession (sailor) +0, Use Rope +1", notes: "1 sp/day (DMG p. 105) — Basic rowing and cargo hauling" },
    { role_name: "Able Seaman (Trained Sailor)", category: "Sailors & Deckhands", race_class: "Human Expert 1", daily_wage_gp: 0.30, skill_summary: "Profession (sailor) +5, Climb +4, Use Rope +5", notes: "3 sp/day (Stormwrack p. 94) — Full rigging and watch duty" },
    { role_name: "Veteran Topman", category: "Sailors & Deckhands", race_class: "Human Expert 2", daily_wage_gp: 0.50, skill_summary: "Profession (sailor) +8, Climb +7, Balance +6", notes: "5 sp/day — Elite rigging specialist" },
    { role_name: "Boatswain (Bosun)", category: "Ship's Officers", race_class: "Human Expert 3", daily_wage_gp: 1.00, skill_summary: "Profession (sailor) +8, Craft (shipmaking) +6, Intimidate +5", notes: "1 gp/day — Oversees deck crew and repairs" },
    { role_name: "Navigator / Sailing Master", category: "Ship's Officers", race_class: "Human Expert 4", daily_wage_gp: 2.00, skill_summary: "Profession (sailor) +10, Knowledge (geography) +8, Survival +6", notes: "2 gp/day — Charts courses and reads weather" },
    { role_name: "First Mate", category: "Ship's Officers", race_class: "Human Fighter 2 / Expert 2", daily_wage_gp: 3.00, skill_summary: "Profession (sailor) +10, Diplomacy +6, Intimidate +7", notes: "3 gp/day — Second-in-command" },
    { role_name: "Hired Captain", category: "Ship's Officers", race_class: "Human Fighter 3 / Expert 3", daily_wage_gp: 5.00, skill_summary: "Profession (sailor) +12, Knowledge (nature) +6, Intimidate +8", notes: "5 gp/day — Full master-and-commander" },
    { role_name: "Ship's Marine", category: "Marines & Siege Crew", race_class: "Human Warrior 1", daily_wage_gp: 0.50, skill_summary: "Attack +2, Balance +2, Swim +2", notes: "5 sp/day — Boarding defense and deck security" },
    { role_name: "Siege Engineer / Gunner", category: "Marines & Siege Crew", race_class: "Human Expert 2", daily_wage_gp: 1.00, skill_summary: "Profession (siege engineer) +7, Craft (siege engine) +5", notes: "1 gp/day — Fires ballistae/catapults without penalty" },
    { role_name: "Ship's Carpenter", category: "Specialists", race_class: "Human Expert 3", daily_wage_gp: 1.00, skill_summary: "Craft (shipmaking) +8, Profession (sailor) +4", notes: "1 gp/day — Repairs hull and rigging damage at sea" },
    { role_name: "Ship's Surgeon", category: "Specialists", race_class: "Human Expert 3", daily_wage_gp: 2.00, skill_summary: "Heal +8, Profession (herbalist) +5", notes: "2 gp/day — Treats wounds and sea illnesses" }
  ].freeze

  def aboard_ship?
    vehicle_id.present? && assignment_status == "Aboard Ship"
  end

  def deployed_to_battle?
    assignment_status == "Deployed to Battle"
  end

  def incapacitated?
    max_hp.to_i > 0 && current_hp.to_i <= 0
  end

  def adjust_hp!(delta)
    updated = (current_hp.to_i + delta.to_i).clamp(-10, max_hp.to_i)
    update_column(:current_hp, updated)
  end

  private

  def sync_initial_hp
    self.max_hp = 6 if max_hp.to_i <= 0
    self.current_hp = max_hp if current_hp.nil?
  end

  def sync_vehicle_complements
    # Recalculate complement on both current and previous vehicle if reassigned
    [ vehicle_id, vehicle_id_before_last_save ].compact.uniq.each do |vid|
      v = Vehicle.find_by(id: vid)
      next unless v && !v.destroyed?

      active_count = v.npcs.aboard.count
      v.update_column(:current_complement, active_count)
    end
  end
end
