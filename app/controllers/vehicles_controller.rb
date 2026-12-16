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
      sections = Array(@vehicle.hull_sections_current_hp).map(&:to_i)
      sections = Array.new([ @vehicle.hull_sections.to_i, 1 ].max, @vehicle.hull_section_hp.to_i) if sections.empty?
      if idx >= 0 && idx < sections.length
        effective =
          if delta < 0
            raw = delta.abs
            dmg = apply_hardness ? [ raw - @vehicle.hull_section_hardness.to_i, 0 ].max : raw
            -dmg
          else
            delta
          end
        sections[idx] = (sections[idx] + effective).clamp(0, @vehicle.hull_section_hp.to_i)
        @vehicle.update_column(:hull_sections_current_hp, sections)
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
      :watch, :cargo, :cost, :notes
    )
  end
end
