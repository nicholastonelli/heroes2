class NpcsController < ApplicationController
  before_action :set_npc, only: [ :show, :update, :edit, :destroy, :assign, :adjust_hp, :add_class_level, :remove_class_level, :update_skills ]
  before_action :set_character
  before_action :authorize_character_management!, except: [ :index, :show ]

  def index
    scope = @character.present? ? @character.npcs : Npc.all
    scope = scope.where(vehicle_id: params[:vehicle_id]) if params[:vehicle_id].present?

    if params[:q].present?
      term = "%#{ActiveRecord::Base.sanitize_sql_like(params[:q].strip)}%"
      scope = scope.where("npcs.name LIKE :q OR npcs.role_name LIKE :q OR npcs.skill_summary LIKE :q", q: term)
    end

    @npcs = scope.includes(:character, :vehicle, :vehicle_weapon).order(:name)
    @vehicles = (@character.present? ? @character.vehicles : Vehicle.all).order(:name)
  end

  def show
    @characters = Character.order(:name)
    @vehicles = Vehicle.includes(:character).order(:name)
  end

  def edit
    @characters = Character.order(:name)
    @vehicles = Vehicle.order(:name)
  end

  def new
    @npc = Npc.new(
      character_id: @character&.id,
      vehicle_id: params[:vehicle_id],
      assignment_status: params[:vehicle_id].present? ? "Aboard Ship" : "Unassigned",
      role_name: "Able Seaman",
      category: "Sailors & Deckhands",
      race_class: "Human Commoner 1",
      daily_wage_gp: 0.30,
      max_hp: 6,
      current_hp: 6,
      armor_class: 12,
      attack_bonus: "+1",
      weapon_damage: "1d6",
      speed: "30 ft.",
      fort_save: 2,
      ref_save: 1,
      will_save: 0
    )
    @characters = Character.order(:name)
    @vehicles = Vehicle.order(:name)
  end

  def create
    count = [ params[:hire_count].to_i, 1 ].max
    scope = @character.present? ? @character.npcs : Npc.all
    existing = scope.pluck(:name)

    generated_names =
      if params[:name_pool].present?
        Npc.generate_unique_names(params[:name_pool], count, existing_names: existing)
      else
        base_name = npc_params[:name].presence || npc_params[:role_name]
        Array.new(count) { |i| count > 1 ? "#{base_name} ##{i + 1}" : base_name }
      end

    attrs = npc_params.to_h
    attrs["character_id"] = @character.id if @character.present?
    attrs["assignment_status"] = attrs["vehicle_id"].present? ? "Aboard Ship" : "Unassigned" if attrs["assignment_status"].blank?

    # Strip blank numeric/string fields so database/model defaults apply instead of NULL
    %w[max_hp current_hp armor_class fort_save ref_save will_save daily_wage_gp].each do |col|
      attrs.delete(col) if attrs[col].blank?
    end

    starting_class_id = params[:starting_class_id].presence
    starting_level    = [ params[:starting_level].to_i, 1 ].max

    created = []
    Npc.transaction do
      generated_names.each do |record_name|
        npc = Npc.create!(attrs.merge("name" => record_name))

        if starting_class_id.present?
          npc.character_class_levels.create!(
            character_class_id: starting_class_id,
            level: starting_level
          )
        end

        if npc.race.present? || npc.character_class_levels.any?
          npc.recalculate_stats_from_build!(reset_hp: attrs["max_hp"].blank?)
        end

        created << npc
      end
    end

    destination =
      if @character.present?
        @character
      elsif created.one?
        npc_path(created.first)
      else
        npcs_path
      end

    respond_to do |format|
      format.turbo_stream do
        if @character.present? && request.referer.to_s.exclude?(new_npc_path)
          render turbo_stream: refresh_npc_streams
        else
          redirect_to destination, status: :see_other, notice: "Created #{count} #{'NPC'.pluralize(count)}."
        end
      end
      format.html do
        redirect_to destination, status: :see_other, notice: "Created #{count} #{'NPC'.pluralize(count)}."
      end
    end
  rescue ActiveRecord::RecordInvalid => e
    @npc = e.record
    @characters = Character.order(:name)
    @vehicles = Vehicle.order(:name)
    flash.now[:alert] = @npc.errors.full_messages.to_sentence
    render :new, status: :unprocessable_entity
  end

  def update
    @npc.update!(npc_params)
    if @npc.race.present? || @npc.character_class_levels.any?
      @npc.recalculate_stats_from_build!(reset_hp: params[:recalculate_hp] == "1")
    end
    respond_to do |format|
      format.turbo_stream do
        if @character.present? && request.referer.to_s.exclude?(npc_path(@npc)) && request.referer.to_s.exclude?(edit_npc_path(@npc))
          render turbo_stream: refresh_npc_streams
        else
          redirect_to npc_path(@npc), status: :see_other, notice: "#{@npc.name} updated."
        end
      end
      format.html { redirect_to npc_path(@npc), status: :see_other, notice: "#{@npc.name} updated." }
    end
  rescue ActiveRecord::RecordInvalid => e
    @npc = e.record
    @characters = Character.order(:name)
    @vehicles = Vehicle.order(:name)
    flash.now[:alert] = @npc.errors.full_messages.to_sentence
    render :edit, status: :unprocessable_entity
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
    fallback =
      if @npc.vehicle.present?
        vehicle_path(@npc.vehicle)
      elsif @character.present?
        character_path(@character)
      else
        npcs_path
      end

    @npc.destroy
    respond_to do |format|
      format.turbo_stream do
        if @character.present?
          render turbo_stream: refresh_npc_streams
        else
          redirect_to npcs_path, notice: "#{name} dismissed."
        end
      end
      format.html { redirect_back fallback_location: fallback, notice: "#{name} dismissed." }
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

  def add_class_level
    class_id = params[:character_class_id]
    levels_to_add = [ params[:levels].to_i, 1 ].max

    ccl = @npc.character_class_levels.find_or_initialize_by(character_class_id: class_id)
    new_level = (ccl.persisted? ? ccl.level : 0) + levels_to_add
    ccl.update!(level: [ new_level, 20 ].min)

    @npc.recalculate_stats_from_build!(reset_hp: true)
    redirect_to npc_path(@npc), notice: "#{@npc.name} advanced to #{@npc.display_race_class}!"
  rescue ActiveRecord::RecordInvalid => e
    redirect_to npc_path(@npc), alert: e.record.errors.full_messages.to_sentence
  end

  def remove_class_level
    ccl = @npc.character_class_levels.find(params[:class_level_id])
    if ccl.level > 1 && params[:remove_all] != "1"
      ccl.update!(level: ccl.level - 1)
    else
      ccl.destroy!
    end

    @npc.recalculate_stats_from_build!(reset_hp: true)
    redirect_to npc_path(@npc), notice: "Updated class levels for #{@npc.name}."
  end

  def adjust_hp
    @npc.adjust_hp!(params[:delta].to_i)

    respond_to do |format|
      format.turbo_stream { render turbo_stream: refresh_npc_streams }
      format.html { redirect_back fallback_location: @character }
    end
  end

  def update_skills
    raw_ranks = params.fetch(:skill_ranks, {}).to_unsafe_h
    cleaned_ranks = {}

    Npc::SKILLS.each do |key, _, _|
      val = raw_ranks[key].to_f
      next if val <= 0

      clamped = [ val, @npc.max_skill_ranks(key) ].min
      cleaned_ranks[key] = (clamped % 1).zero? ? clamped.to_i : clamped
    end

    @npc.update!(skill_ranks: cleaned_ranks)
    @npc.recalculate_stats_from_build!(reset_hp: false)

    redirect_to npc_path(@npc), notice: "Updated skill ranks for #{@npc.name}."
  end

  private

  def set_npc
    @npc = Npc.includes(:character, :vehicle, :vehicle_weapon, :race, character_class_levels: :character_class).find(params[:id])
  end

  def set_character
    @character =
      if params[:character_id].present?
        Character.find(params[:character_id])
      else
        @npc&.character
      end
  end

  def load_build_options
    @characters = Character.order(:name)
    @vehicles = Vehicle.includes(:character).order(:name)
    @grouped_races = Race.grouped_by_source
    @character_classes = CharacterClass.order(:category, :name)
  end

  def authorize_character_management!
    if @character.present?
      unless can_manage_character?(@character)
        redirect_to @character, alert: "You are not authorized to manage NPCs for this character."
      end
    elsif !authenticated?
      redirect_to root_path, alert: "You must be signed in to manage NPCs."
    end
  end

  def refresh_npc_streams(payroll_notice: nil)
    return [] if @character.blank?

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
    params.require(:npc).permit(
      :name, :role_name, :category, :race_id, :race_class, :daily_wage_gp,
      :strength, :dexterity, :constitution, :intelligence, :wisdom, :charisma,
      :max_hp, :current_hp, :armor_class, :attack_bonus, :weapon_damage,
      :fort_save, :ref_save, :will_save, :speed, :assignment_status,
      :vehicle_id, :vehicle_weapon_id, :skill_summary, :notes
    )
  end
end
