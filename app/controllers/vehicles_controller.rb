class VehiclesController < ApplicationController
  before_action :set_character
  before_action :set_vehicle, only: [ :show, :edit, :update, :destroy ]
  before_action :authorize_vehicle_management!, except: [ :index, :show ]

  def index
    @vehicles = @character ? @character.vehicles.order(:name) : Vehicle.includes(:character).order(:name)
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
      :rigging_hp, :rigging_ac, :rigging_hardness,
      :light_mounts, :heavy_mounts, :space,
      :complement, :current_complement, :max_capacity,
      :watch, :cargo, :cost, :notes
    )
  end
end
