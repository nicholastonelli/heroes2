class NpcsController < ApplicationController
  before_action :set_character
  before_action :authorize_character_management!
  before_action :set_npc, only: [ :update, :destroy, :assign, :adjust_hp ]

  def create
    count = [ params[:hire_count].to_i, 1 ].max
    existing = @character.npcs.pluck(:name)

    generated_names =
      if params[:name_pool].present?
        Npc.generate_unique_names(params[:name_pool], count, existing_names: existing)
      else
        base_name = npc_params[:name].presence || npc_params[:role_name]
        Array.new(count) { |i| count > 1 ? "#{base_name} ##{i + 1}" : base_name }
      end

    Npc.transaction do
      generated_names.each do |record_name|
        @character.npcs.create!(npc_params.merge(name: record_name))
      end
    end

    respond_to do |format|
      format.turbo_stream { render turbo_stream: refresh_npc_streams }
      format.html { redirect_back fallback_location: @character, notice: "Recruited #{count} crew." }
    end
  end

  def update
    @npc.update!(npc_params)
    respond_to do |format|
      format.turbo_stream { render turbo_stream: refresh_npc_streams }
      format.html { redirect_back fallback_location: @character, notice: "#{@npc.name} updated." }
    end
  end

  def assign
    @npc.update!(
      vehicle_id: params[:vehicle_id].presence,
      assignment_status: params[:assignment_status].presence || (params[:vehicle_id].present? ? "Aboard Ship" : "On Shore / Leave")
    )

    respond_to do |format|
      format.turbo_stream { render turbo_stream: refresh_npc_streams }
      format.html { redirect_back fallback_location: @character }
    end
  end

  def destroy
    name = @npc.name
    @npc.destroy
    respond_to do |format|
      format.turbo_stream { render turbo_stream: refresh_npc_streams }
      format.html { redirect_back fallback_location: @character, notice: "#{name} dismissed." }
    end
  end

  def pay_wages
    days = [ params[:days].to_i, 1 ].max
    scope = params[:vehicle_id].present? ? @character.npcs.where(vehicle_id: params[:vehicle_id]) : @character.npcs
    total_due = (scope.sum(:daily_wage_gp).to_f * days).round(2)

    if total_due <= 0 || @character.gold.to_f < total_due
      return redirect_back(fallback_location: @character, alert: "Unable to process payroll (check active wages and purse balance).")
    end

    @character.update!(gold: (@character.gold.to_f - total_due).round(2))
    formatted_paid = helpers.number_with_precision(total_due, precision: 2, strip_insignificant_zeros: true, delimiter: ",")

    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: refresh_npc_streams(payroll_notice: "Paid #{formatted_paid} gp for #{days} #{'day'.pluralize(days)} of wages.")
      end
      format.html { redirect_back fallback_location: @character, notice: "Paid #{formatted_paid} gp for #{days} #{'day'.pluralize(days)}." }
    end
  end

  def adjust_hp
    @npc.adjust_hp!(params[:delta].to_i)

    respond_to do |format|
      format.turbo_stream { render turbo_stream: refresh_npc_streams }
      format.html { redirect_back fallback_location: @character }
    end
  end

  private

  def set_character
    @character = Character.find(params[:character_id])
  end

  def set_npc
    @npc = @character.npcs.find(params[:id])
  end

  def authorize_character_management!
    unless can_manage_character?(@character)
      redirect_to @character, alert: "You are not authorized to manage NPCs for this character."
    end
  end

  def refresh_npc_streams(payroll_notice: nil)
    streams = []
    vehicle_id = params[:context_vehicle_id] || params[:vehicle_id] || @npc&.vehicle_id

    if vehicle_id.present? && (vehicle = @character.vehicles.find_by(id: vehicle_id))
      vehicle.reload
      streams << turbo_stream.update("vehicle_capacity_grid", partial: "vehicles/capacity_grid", locals: { vehicle: vehicle })
      streams << turbo_stream.update("vehicle_crew_board", partial: "vehicles/crew_board", locals: { vehicle: vehicle, character: @character, payroll_notice: payroll_notice })
    end

    streams << turbo_stream.update("character_npcs_board", partial: "characters/npcs_board", locals: { character: @character, payroll_notice: payroll_notice })
    streams
  end

  def npc_params
    params.require(:npc).permit(:vehicle_id, :name, :role_name, :category, :race_class, :assignment_status, :daily_wage_gp, :skill_summary, :notes)
  end
end
