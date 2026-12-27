class VehiclesController < ApplicationController
  before_action :set_character
  before_action :set_vehicle, only: [ :show, :edit, :update, :destroy, :adjust_section, :repair_all ]
  before_action :authorize_vehicle_management!, except: [ :index, :show ]

  def index
    scope = @character ? @character.vehicles : Vehicle.includes(:character)
    @vehicles = scope.includes(:vehicle_weapons, :character_assets).order(:name)
  end

  def show
  end

  def new
    @vehicle = @character ? @character.vehicles.build : Vehicle.new
  end

  def create
    @vehicle = @character ? @character.vehicles.build(vehicle_params) : Vehicle.new(vehicle_params)

    if @vehicle.save
      redirect_target = @character || @vehicle
      redirect_to redirect_target, notice: "#{@vehicle.name} created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @vehicle.update(vehicle_params)
      redirect_target = @character || @vehicle
      redirect_to redirect_target, notice: "#{@vehicle.name} updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    name = @vehicle.name
    redirect_target = @character || vehicles_path
    @vehicle.destroy
    redirect_to redirect_target, notice: "#{name} removed."
  end

  def adjust_section
    index = params[:section_index].to_i
    delta = params[:delta].to_i
    bypass_hardness = params[:apply_hardness] != "1"

    if params[:target] == "rigging"
      if delta < 0
        @vehicle.damage_rigging_section!(index, delta.abs, bypass_hardness: bypass_hardness)
      elsif delta > 0
        @vehicle.repair_rigging_section!(index, delta)
      end
    else
      if delta < 0
        @vehicle.damage_section!(index, delta.abs, bypass_hardness: bypass_hardness)
      elsif delta > 0
        @vehicle.repair_section!(index, delta)
      end
    end

    respond_to do |format|
      format.turbo_stream { render turbo_stream: refresh_structure_streams }
      format.html { redirect_to (@character ? character_vehicle_path(@character, @vehicle) : vehicle_path(@vehicle)) }
    end
  end

  def refresh_structure_streams
    streams = [
      turbo_stream.update(
        "vehicle_hull_sections_board",
        partial: "vehicles/hull_sections_board",
        locals: { vehicle: @vehicle, character: @character }
      )
    ]

    if @vehicle.rigging_hp.to_i > 0
      streams << turbo_stream.update(
        "vehicle_rigging_sections_board",
        partial: "vehicles/rigging_sections_board",
        locals: { vehicle: @vehicle, character: @character }
      )
    end

    streams
  end

  def repair_all
    case params[:target]
    when "rigging"
      @vehicle.repair_all_rigging!
      notice_msg = "#{@vehicle.name} rigging fully repaired."
    when "hull"
      @vehicle.repair_all_hull!
      notice_msg = "#{@vehicle.name} hull fully repaired."
    else
      @vehicle.repair_all!
      notice_msg = "#{@vehicle.name} fully repaired."
    end

    @vehicle.reload

    respond_to do |format|
      format.turbo_stream { render turbo_stream: refresh_structure_streams }
      format.html { redirect_to (@character ? character_vehicle_path(@character, @vehicle) : vehicle_path(@vehicle)), notice: notice_msg }
    end
  end

  # GET /vehicles/battle?vehicle_ids[]=1&vehicle_ids[]=2
  def battle
    @all_vehicles = Vehicle.includes(:character).order(:name)

    selected_ids = Array(params[:vehicle_ids]).reject(&:blank?).map(&:to_i).uniq
    if selected_ids.any?
      loaded = Vehicle.includes(:character, :vehicle_weapons, :npcs)
                      .where(id: selected_ids)
                      .index_by(&:id)
      @battle_vehicles = selected_ids.filter_map { |id| loaded[id] }
    else
      @battle_vehicles = []
    end
  end

  # PATCH /vehicles/:id/battle_adjust_hp
  def battle_adjust_hp
    @vehicle = Vehicle.includes(:character, :vehicle_weapons, :npcs).find(params[:id])
    owner = @vehicle.character
    authorized = owner.present? ? can_manage_character?(owner) : authenticated?

    unless authorized
      return redirect_to battle_vehicles_path, alert: "You are not authorized to modify #{@vehicle.name}."
    end

    target = params[:target].to_s
    delta = params[:delta].to_i
    apply_hardness = params[:apply_hardness].to_s == "1"

    case target
    when "hull"
      idx = params[:section_index].to_i
      if delta < 0
        raw = delta.abs
        dmg = apply_hardness ? [ raw - @vehicle.hull_section_hardness.to_i, 0 ].max : raw
        apply_hull_section_damage!(@vehicle, idx, dmg)
      elsif delta > 0
        sections = Array(@vehicle.hull_sections_current_hp).map(&:to_i)
        sections = Array.new([ @vehicle.hull_sections.to_i, 1 ].max, @vehicle.hull_section_hp.to_i) if sections.empty?
        if idx >= 0 && idx < sections.length
          sections[idx] = (sections[idx] + delta).clamp(0, @vehicle.hull_section_hp.to_i)
          @vehicle.update_column(:hull_sections_current_hp, sections)
        end
      end
    when "rigging"
      idx = params[:section_index].to_i
      sections = Array(@vehicle.rigging_sections_current_hp).map(&:to_i)
      sections = Array.new([ @vehicle.rigging_sections.to_i, 1 ].max, @vehicle.rigging_hp.to_i) if sections.empty?
      if idx >= 0 && idx < sections.length
        effective =
          if delta < 0
            raw = delta.abs
            dmg = apply_hardness ? [ raw - @vehicle.rigging_hardness.to_i, 0 ].max : raw
            -dmg
          else
            delta
          end
        sections[idx] = (sections[idx] + effective).clamp(0, @vehicle.rigging_hp.to_i)
        @vehicle.update_columns(
          rigging_sections_current_hp: sections,
          current_rigging_hp: sections.sum
        )
      end
    when "weapon"
      weapon = @vehicle.vehicle_weapons.find(params[:weapon_id])
      if delta < 0
        weapon.damage!(delta.abs, bypass_hardness: !apply_hardness)
      elsif delta > 0
        weapon.repair!(delta)
      end
    end

    @vehicle.reload
    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: turbo_stream.replace(
          "battle_vehicle_#{@vehicle.id}",
          partial: "vehicles/battle_vehicle_card",
          locals: { vehicle: @vehicle }
        )
      end
      format.html { redirect_back fallback_location: battle_vehicles_path }
    end
  end

  # POST /vehicles/battle_attack
  def battle_attack
    if params[:attacker_weapon_pair].present?
      pair_attacker_id, pair_weapon_id = params[:attacker_weapon_pair].to_s.split(":", 2)
    else
      pair_attacker_id = params[:attacker_id]
      pair_weapon_id = params[:weapon_id]
    end

    attacker = Vehicle.includes(:character, :vehicle_weapons, :npcs).find(pair_attacker_id)
    defender = Vehicle.includes(:character, :vehicle_weapons, :npcs).find(params[:defender_id])
    weapon = attacker.vehicle_weapons.find(pair_weapon_id)

    target_zone = params[:target_zone].to_s.downcase.presence_in(%w[overall hull rigging weapon]) || "overall"
    hull_count = [ defender.hull_sections.to_i, 1 ].max
    section_idx =
      if target_zone == "overall"
        hull_hps = Array(defender.hull_sections_current_hp).map(&:to_i)
        hull_hps = Array.new(hull_count, defender.hull_section_hp.to_i) if hull_hps.empty?
        intact_indices = hull_hps.each_index.select { |i| hull_hps[i] > 0 }
        pool = intact_indices.presence || (0...hull_count).to_a

        side_pool = filter_hull_indices_by_facing(pool, hull_count, params[:defender_facing])
        (side_pool.presence || pool).sample
      else
        [ params[:section_index].to_i, 0 ].max
      end

    attack_mod = params[:attack_mod].to_i
    apply_hardness = params[:apply_hardness].to_s == "1"
    consume_ammo = params[:consume_ammo].to_s == "1"

    distance_ft = params[:distance_ft].present? ? params[:distance_ft].to_i : nil
    range_penalty = 0

    if distance_ft && (inc_match = weapon.range_increment.to_s.match(/(\d+)\s*ft/i))
      inc_ft = inc_match[1].to_i
      min_match = weapon.range_increment.to_s.match(/(\d+)\s*ft\.?\s*min/i)
      min_ft = min_match ? min_match[1].to_i : 0
      max_increments = min_ft > 0 ? 10 : 5

      if inc_ft > 0
        increments = distance_ft.zero? ? 1 : (distance_ft.to_f / inc_ft).ceil
        if (min_ft > 0 && distance_ft < min_ft) || increments > max_increments
          return redirect_back(fallback_location: battle_vehicles_path, alert: "#{weapon.name} cannot fire at #{distance_ft} ft. (out of range bounds).")
        end
        range_penalty = increments > 1 ? -2 * (increments - 1) : 0
      end
    end


    # 1. Calculate range-increment penalty from map distance (if set)
    distance_ft = params[:distance_ft].present? ? params[:distance_ft].to_i : nil
    range_penalty = 0

    if distance_ft && (inc_match = weapon.range_increment.to_s.match(/(\d+)\s*ft/i))
      inc_ft = inc_match[1].to_i
      min_match = weapon.range_increment.to_s.match(/(\d+)\s*ft\.?\s*min/i)
      min_ft = min_match ? min_match[1].to_i : 0
      max_increments = min_ft > 0 ? 10 : 5

      if inc_ft > 0
        increments = distance_ft.zero? ? 1 : (distance_ft.to_f / inc_ft).ceil
        if (min_ft > 0 && distance_ft < min_ft) || increments > max_increments
          return redirect_back(
            fallback_location: battle_vehicles_path,
            alert: "#{weapon.name} cannot fire at #{distance_ft} ft. (out of range bounds)."
          )
        end
        range_penalty = increments > 1 ? -2 * (increments - 1) : 0
      end
    end

    # 2. Apply weather ranged penalty (-2 Strong Wind, -4 Squall)
    weather_penalty = params[:weather_penalty].to_i.clamp(-10, 0)

    # 3. Combine base modifier, range penalty, and weather penalty
    effective_attack_mod = attack_mod + range_penalty + weather_penalty
    d20 = rand(1..20)
    total_attack = d20 + effective_attack_mod
    target_weapon =
      if target_zone == "weapon" && params[:target_weapon_id].present?
        found = VehicleWeapon.find_by(id: params[:target_weapon_id])
        defender = found.vehicle if found && found.vehicle_id != defender.id
        found
      end
      target_ac, hardness =
      case target_zone
      when "overall"
        [ defender.overall_ac.to_i, defender.hull_section_hardness.to_i ]
      when "rigging"
        [ defender.rigging_ac.to_i, defender.rigging_hardness.to_i ]
      when "weapon"
        [ defender.overall_ac.to_i, target_weapon&.hardness.to_i ]
      else
        [ defender.hull_section_ac.to_i, defender.hull_section_hardness.to_i ]
      end

    damage_zone = target_zone == "overall" ? "hull" : target_zone

    hit = d20 == 20 || (d20 != 1 && total_attack >= target_ac)
    raw_damage = 0
    applied_damage = 0

    if consume_ammo && weapon.ammo_count.to_i > 0
      weapon.update_column(:ammo_count, weapon.ammo_count.to_i - 1)
    end

    splash_events = []

    if hit
      raw_damage = roll_dice_expression(weapon.damage)
      applied_damage = apply_hardness ? [ raw_damage - hardness, 0 ].max : raw_damage
      splash_events = apply_battle_damage!(defender, damage_zone, section_idx, target_weapon, applied_damage)
    end

    round_num = [ params[:round].to_i, 1 ].max

    target_label =
      case target_zone
      when "overall"
        "Overall AC → #{battle_hull_section_label(defender, section_idx)}"
      when "weapon"
        target_weapon&.name || "Weapon"
      when "hull"
        battle_hull_section_label(defender, section_idx)
      else
        "Rigging ##{section_idx + 1}"
      end

    result = {
      round: round_num,
      attacker_name: attacker.name,
      weapon_name: weapon.name,
      defender_name: defender.name,
      target_label: target_label,
      distance_ft: distance_ft,
      range_penalty: range_penalty,
      weather_penalty: weather_penalty,
      d20: d20,
      attack_mod: effective_attack_mod,
      total_attack: total_attack,
      target_ac: target_ac,
      hit: hit,
      raw_damage: raw_damage,
      hardness: apply_hardness ? hardness : 0,
      applied_damage: applied_damage,
      splash_events: splash_events
    }

    attacker.reload
    defender.reload

    respond_to do |format|
      format.turbo_stream do
        streams = [
          turbo_stream.prepend(
            "battle_attack_log",
            partial: "vehicles/battle_attack_result",
            locals: { result: result }
          ),
          turbo_stream.replace(
            "battle_vehicle_#{defender.id}",
            partial: "vehicles/battle_vehicle_card",
            locals: { vehicle: defender }
          )
        ]
        if attacker.id != defender.id
          streams << turbo_stream.replace(
            "battle_vehicle_#{attacker.id}",
            partial: "vehicles/battle_vehicle_card",
            locals: { vehicle: attacker }
          )
        end
        render turbo_stream: streams
      end
      format.html { redirect_back fallback_location: battle_vehicles_path }
    end
  end

  def assign_helmsman
    vehicle = Vehicle.find(params[:id])
    npc = params[:helmsman_id].present? ? vehicle.npcs.find_by(id: params[:helmsman_id]) : nil

    if params[:helmsman_id].present? && npc.nil?
      return redirect_back(fallback_location: vehicle_path(vehicle), alert: "Helmsman must be aboard #{vehicle.name}.")
    end

    vehicle.update!(helmsman: npc)
    notice_msg = npc ? "#{npc.name} assigned to the helm of #{vehicle.name}." : "Helm cleared on #{vehicle.name}."
    redirect_back fallback_location: vehicle_path(vehicle), notice: notice_msg
  end

  def assign_captain
    vehicle = Vehicle.find(params[:id])
    raw = params[:captain_key].to_s

    if raw.blank?
      vehicle.update!(captain_type: nil, captain_id: nil)
      return redirect_back(fallback_location: vehicle_path(vehicle), status: :see_other, notice: "Captain cleared on #{vehicle.name}.")
    end

    type, id = raw.split(":", 2)
    record =
      case type
      when "Character"
        Character.find_by(id: id)
      when "Npc"
        vehicle.npcs.find_by(id: id)
      end

    if record.nil?
      return redirect_back(fallback_location: vehicle_path(vehicle), status: :see_other, alert: "Selected captain must be a valid PC or an NPC aboard #{vehicle.name}.")
    end

    vehicle.update!(captain_type: record.class.name, captain_id: record.id)
    redirect_back fallback_location: vehicle_path(vehicle), status: :see_other, notice: "#{record.name} appointed captain of #{vehicle.name}."
  end

  private

  def set_character
    @character = Character.find(params[:character_id]) if params[:character_id].present?
  end

  def set_vehicle
    @vehicle = @character ? @character.vehicles.find(params[:id]) : Vehicle.find(params[:id])
    @character ||= @vehicle.character
  end

  def authorize_vehicle_management!
    target_character = @character || Character.find_by(id: params.dig(:vehicle, :character_id))
    return if target_character.nil?

    unless can_manage_character?(target_character)
    redirect_to (target_character || vehicles_path), alert: "You are not authorized to manage vehicles for this character."
    end
  end

  def vehicle_params
    params.require(:vehicle).permit(
      :character_id, :name, :vehicle_type, :size, :description,
      :seaworthiness, :ship_handling, :speed, :overall_ac,
      :hull_sections, :hull_section_hp, :hull_section_ac, :hull_section_hardness,
      :rigging_sections, :rigging_hp, :rigging_ac, :rigging_hardness,
      :light_mounts, :heavy_mounts, :space,
      :complement, :current_complement, :max_capacity,
      :watch, :cargo, :cost, :notes, :helmsman_id
    )
  end

  def roll_dice_expression(expr)
    match = expr.to_s.strip.match(/\A(\d+)d(\d+)\s*([+-]\s*\d+)?/i)
    return expr.to_i unless match

    count = match[1].to_i.clamp(1, 50)
    sides = match[2].to_i.clamp(2, 100)
    bonus = match[3].to_s.delete(" ").to_i
    [ Array.new(count) { rand(1..sides) }.sum + bonus, 0 ].max
  end

  def apply_battle_damage!(defender, target_zone, section_idx, target_weapon, amount)
    return [] if amount <= 0

    case target_zone
    when "hull"
      apply_hull_section_damage!(defender, section_idx, amount)
    when "rigging"
      sections = Array(defender.rigging_sections_current_hp).map(&:to_i)
      sections = Array.new([ defender.rigging_sections.to_i, 1 ].max, defender.rigging_hp.to_i) if sections.empty?
      idx = section_idx.clamp(0, sections.length - 1)
      sections[idx] = [ sections[idx] - amount, 0 ].max
      defender.update_columns(
        rigging_sections_current_hp: sections,
        current_rigging_hp: sections.sum
      )
      []
    when "weapon"
      target_weapon&.damage!(amount, bypass_hardness: true)
      []
    else
      []
    end
  end

  def battle_hull_section_label(vehicle, section_idx)
    total = [ vehicle.hull_sections.to_i, 1 ].max
    idx = section_idx.clamp(0, total - 1)

    if total.odd? && idx == total - 1
      "Stern / Center"
    else
      row_num = (idx / 2) + 1
      idx.even? ? "Port #{row_num}" : "Starboard #{row_num}"
    end
  end

  def adjacent_hull_indices(total, idx)
    return [] if total <= 1
    return [ 1 - idx ] if total == 2

    port_indices = (0...total).select { |i| i.even? && !(total.odd? && i == total - 1) }
    starboard_indices = (0...total).select(&:odd?).reverse
    stern_indices = total.odd? ? [ total - 1 ] : []

    ring = port_indices + stern_indices + starboard_indices
    pos = ring.index(idx)
    return [] unless pos

    [
      ring[(pos - 1) % ring.length],
      ring[(pos + 1) % ring.length]
    ].uniq
  end

  def apply_hull_section_damage!(vehicle, idx, amount)
    total = [ vehicle.hull_sections.to_i, 1 ].max
    sec_max = vehicle.hull_section_hp.to_i
    sections = Array(vehicle.hull_sections_current_hp).map(&:to_i)
    sections = Array.new(total, sec_max) if sections.empty?

    target_idx = idx.clamp(0, sections.length - 1)
    splash_dmg = sec_max / 2
    breached_queue = []
    splash_events = []

    if amount > 0 && sections[target_idx] > 0
      sections[target_idx] = [ sections[target_idx] - amount, 0 ].max
      breached_queue << target_idx if sections[target_idx] == 0
    end

    while (breached_idx = breached_queue.shift)
      next if splash_dmg <= 0

      adjacent_hull_indices(sections.length, breached_idx).each do |adj_idx|
        next if sections[adj_idx] <= 0

        sections[adj_idx] = [ sections[adj_idx] - splash_dmg, 0 ].max
        splash_events << "#{battle_hull_section_label(vehicle, adj_idx)} (-#{splash_dmg} hp)"
        breached_queue << adj_idx if sections[adj_idx] == 0
      end
    end

    vehicle.update_column(:hull_sections_current_hp, sections)
    splash_events
  end

  def filter_hull_indices_by_facing(indices, hull_count, facing)
    case facing.to_s.downcase
    when "port"
      indices.select { |i| !(hull_count.odd? && i == hull_count - 1) && i.even? }
    when "starboard"
      indices.select { |i| !(hull_count.odd? && i == hull_count - 1) && i.odd? }
    when "bow"
      # Forward-most row (indices 0 and 1, or 0 on a 1-section hull)
      bow_indices = hull_count == 1 ? [ 0 ] : [ 0, 1 ]
      indices & bow_indices
    when "stern"
      # Aft-most section (odd Stern/Center piece, or the final Port/Starboard row)
      stern_indices = hull_count.odd? ? [ hull_count - 1 ] : [ hull_count - 2, hull_count - 1 ]
      indices & stern_indices
    else
      indices
    end
  end
end
