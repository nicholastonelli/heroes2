class VehicleWeaponsController < ApplicationController
  before_action :set_context
  before_action :authorize_vehicle_management!
  before_action :set_weapon, only: [ :update, :destroy, :fire, :reload_ammo, :adjust_hp ]
  before_action :set_vehicle_weapon, only: [
    :update, :destroy, :advance_reload, :attempt_reload, :fire,
    :update_crew, :assign_npc, :unassign_npc, :reload_ammo, :adjust_hp
  ]

  def create
    @weapon = @vehicle.vehicle_weapons.build(weapon_params)

    respond_to do |format|
      if @weapon.save
        format.turbo_stream { render turbo_stream: refresh_weapons_stream }
        format.html { redirect_to vehicle_redirect_path, notice: "#{@weapon.name} mounted." }
      else
        format.turbo_stream { redirect_to vehicle_redirect_path, alert: @weapon.errors.full_messages.to_sentence }
        format.html { redirect_to vehicle_redirect_path, alert: @weapon.errors.full_messages.to_sentence }
      end
    end
  end

  def update
    @weapon.update(weapon_params)
    respond_to do |format|
      format.turbo_stream { render turbo_stream: refresh_weapons_stream }
      format.html { redirect_to vehicle_redirect_path }
    end
  end

  def advance_reload
    return render_warning("Weapon not found or no longer mounted.") if @vehicle_weapon.nil?
    return render_warning("Assign at least 1 crew member first.", weapon: @vehicle_weapon) if @vehicle_weapon.assigned_crew_count.to_i.zero?

    passed = ActiveModel::Type::Boolean.new.cast(params.fetch(:check_passed, true))
    @vehicle_weapon.advance_reload!(check_passed: passed)
    render_weapon_row
  end

  def fire
    return render_warning("Weapon not found or no longer mounted.") if @vehicle_weapon.nil?
    return render_warning("Assign at least 1 crew member first.", weapon: @vehicle_weapon) if @vehicle_weapon.assigned_crew_count.to_i.zero?

    @vehicle_weapon.fire!
    render_weapon_row
  rescue RuntimeError => e
    render_warning(e.message, weapon: @vehicle_weapon)
  end

  def update_crew
    return render_warning("Weapon not found or no longer mounted.") if @vehicle_weapon.nil?

    crew = params[:assigned_crew_count].to_i.clamp(0, 20)
    @vehicle_weapon.update!(assigned_crew_count: crew)
    render_weapon_row
  end


  def update_crew
    crew = params[:assigned_crew_count].to_i.clamp(0, 20)
    @vehicle_weapon.update!(assigned_crew_count: crew)
    render_weapon_row
  end

  def reload_ammo
    add_qty = (params[:amount].presence || 10).to_i
    @weapon.update!(ammo_count: @weapon.ammo_count.to_i + add_qty)

    respond_to do |format|
      format.turbo_stream { render turbo_stream: refresh_weapons_stream }
      format.html { redirect_to vehicle_redirect_path }
    end
  end

  def destroy
    name = @weapon.name
    @weapon.destroy

    respond_to do |format|
      format.turbo_stream { render turbo_stream: refresh_weapons_stream }
      format.html { redirect_to vehicle_redirect_path, notice: "#{name} unmounted." }
    end
  end

  def adjust_hp
    delta = params[:delta].to_i
    bypass_hardness = params[:apply_hardness].to_s != "1"

    if delta < 0
      @weapon.damage!(delta.abs, bypass_hardness: bypass_hardness)
    elsif delta > 0
      @weapon.repair!(delta)
    end

    respond_to do |format|
      format.turbo_stream { render turbo_stream: refresh_weapons_stream }
      format.html { redirect_to vehicle_redirect_path }
    end
  end

  def assign_npc
    return render_warning("Weapon not found or no longer mounted.") if @vehicle_weapon.nil?

    npc = @vehicle_weapon.vehicle.npcs.find_by(id: params[:npc_id])
    return render_warning("Crew member not found on this vessel.", weapon: @vehicle_weapon) if npc.nil?

    previous_weapon = npc.vehicle_weapon if npc.vehicle_weapon_id != @vehicle_weapon.id

    if npc.update(vehicle_weapon: @vehicle_weapon)
      @vehicle_weapon.reload
      previous_weapon&.reload

      render_reload_feedback(
        "#{npc.name} assigned to #{@vehicle_weapon.name}.",
        passed: true,
        extra_weapons: Array(previous_weapon)
      )
    else
      render_warning(npc.errors.full_messages.to_sentence, weapon: @vehicle_weapon)
    end
  end

  def unassign_npc
    return render_warning("Weapon not found or no longer mounted.") if @vehicle_weapon.nil?

    npc = @vehicle_weapon.assigned_npcs.find_by(id: params[:npc_id])
    return render_warning("Crew member is not assigned to this weapon.", weapon: @vehicle_weapon) if npc.nil?

    npc.update!(vehicle_weapon: nil)
    render_reload_feedback("#{npc.name} unassigned from #{@vehicle_weapon.name}.", passed: true)
  end

  def attempt_reload
    return render_warning("Weapon not found or no longer mounted.") if @vehicle_weapon.nil?

    npc = @vehicle_weapon.assigned_npcs.find_by(id: params[:npc_id])
    return render_warning("Assign an NPC to #{@vehicle_weapon.name} first.", weapon: @vehicle_weapon) if npc.nil?

    result = @vehicle_weapon.attempt_reload_step!(npc)
    render_reload_feedback(result[:message], passed: result[:passed])
  rescue RuntimeError => e
    render_warning(e.message, weapon: @vehicle_weapon)
  end

  private

  def set_context
    @character = Character.find(params[:character_id]) if params[:character_id].present?
    @vehicle = @character ? @character.vehicles.find(params[:vehicle_id]) : Vehicle.find(params[:vehicle_id])
    @character ||= @vehicle.character
  end

  def set_weapon
    @weapon = @vehicle.vehicle_weapons.find(params[:id])
  end

  def set_vehicle_weapon
    @vehicle_weapon = VehicleWeapon.find_by(id: params[:id])
  end

  def render_warning(message, weapon: nil)
    flash.now[:alert] = message

    respond_to do |format|
      format.turbo_stream do
        streams = [
          turbo_stream.update(
            "flash-messages",
            partial: "shared/flash_alert",
            locals: { message: message }
          )
        ]
        streams << weapon_replace_stream(weapon) if weapon.present?
        render turbo_stream: streams
      end
      format.html { redirect_back fallback_location: root_path, alert: message }
    end
  end

  def render_weapon_row
    respond_to do |format|
      format.turbo_stream { render turbo_stream: weapon_replace_stream(@vehicle_weapon) }
      format.html { redirect_back fallback_location: root_path }
    end
  end

  def render_reload_feedback(message, passed:, extra_weapons: [])
    flash.now[passed ? :notice : :alert] = message

    respond_to do |format|
      format.turbo_stream do
        streams = [
          turbo_stream.update(
            "flash-messages",
            partial: "shared/flash_alert",
            locals: { message: message, passed: passed }
          ),
          weapon_replace_stream(@vehicle_weapon)
        ]

        extra_weapons.each do |extra_weapon|
          next if extra_weapon.nil? || extra_weapon.id == @vehicle_weapon.id

          streams << weapon_replace_stream(extra_weapon)
        end

        render turbo_stream: streams
      end
      format.html do
        redirect_back fallback_location: root_path,
                      **(passed ? { notice: message } : { alert: message })
      end
    end
  end

  def weapon_replace_stream(weapon)
    parent = weapon.vehicle

    turbo_stream.replace(
      ActionView::RecordIdentifier.dom_id(weapon),
      partial: "vehicles/weapon_item",
      locals: {
        weapon: weapon,
        vehicle: parent,
        can_manage: true,
        fire_url: ->(w) { polymorphic_path([ :fire, parent, w ]) },
        reload_url: ->(w) { polymorphic_path([ :reload_ammo, parent, w ]) },
        weapon_url: ->(w) { polymorphic_path([ parent, w ]) },
        adjust_hp_url: ->(w) { polymorphic_path([ :adjust_hp, parent, w ]) },
        advance_reload_url: ->(w) { polymorphic_path([ :advance_reload, parent, w ]) },
        attempt_reload_url: ->(w) { polymorphic_path([ :attempt_reload, parent, w ]) },
        update_crew_url: ->(w) { polymorphic_path([ :update_crew, parent, w ]) },
        assign_npc_url: ->(w) { polymorphic_path([ :assign_npc, parent, w ]) },
        unassign_npc_url: ->(w, npc) { polymorphic_path([ :unassign_npc, parent, w ], npc_id: npc.id) }
      }
    )
  end

  def authorize_vehicle_management!
    return if @character.nil? && authenticated?
    unless @character.present? && can_manage_character?(@character)
      redirect_to vehicle_redirect_path, alert: "You are not authorized to manage weapons on this vehicle."
    end
  end

  def vehicle_redirect_path
    @character ? character_vehicle_path(@character, @vehicle) : vehicle_path(@vehicle)
  end

  def refresh_weapons_stream
    @vehicle.reload
    turbo_stream.update(
      "vehicle_weapons_board",
      partial: "vehicles/weapons_board",
      locals: { vehicle: @vehicle, character: @character }
    )
  end

  def weapon_params
    params.require(:vehicle_weapon).permit(
      :name, :mount_type, :damage, :critical, :range_increment,
      :crew_required, :reload_actions, :current_hp, :max_hp, :hardness,
      :ammo_count, :cost, :notes, :facing
    )
  end
end
