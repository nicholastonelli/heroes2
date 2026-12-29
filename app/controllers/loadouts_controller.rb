class LoadoutsController < ApplicationController
  before_action :set_character
  before_action :require_character_access!
  before_action :set_loadout, only: %i[ show edit update destroy equip ]

  # GET /loadouts or /loadouts.json
  def index
    @loadouts = Loadout.all
  end

  # GET /loadouts/1 or /loadouts/1.json
  def show
  end

  # GET /loadouts/new
  def new
    @loadout = Loadout.new
  end

  # GET /loadouts/1/edit
  def edit
  end

  # POST /loadouts or /loadouts.json
  def create
    loadout_name = params[:name].presence || params.dig(:loadout, :name).presence || "Loadout #{@character.loadouts.count + 1}"
    @loadout = @character.loadouts.new(name: loadout_name)

    respond_to do |format|
      if @loadout.save
        @loadout.save_current_gear!
        @character.loadouts.reload

        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "character_loadouts_bar",
            partial: "characters/loadouts",
            locals: { character: @character }
          )
        end
        format.html { redirect_to character_path(@character), notice: "Saved loadout '#{@loadout.name}'." }
        format.json { render :show, status: :created, location: @loadout }
      else
        format.turbo_stream { redirect_to character_path(@character), alert: @loadout.errors.full_messages.to_sentence }
        format.html { redirect_to character_path(@character), alert: @loadout.errors.full_messages.to_sentence }
        format.json { render json: @loadout.errors, status: :unprocessable_entity }
      end
    end
  end

  def equip
    @loadout.equip!
    @character.character_slots.reload

    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: [
          turbo_stream.update(
            "combat_options_section",
            partial: "characters/combat_options",
            locals: { character: @character }
          ),
          turbo_stream.update(
            "magic_item_slots_grid",
            partial: "characters/magic_item_slots",
            locals: { character: @character }
          )
        ]
      end
      format.html { redirect_to character_path(@character), notice: "Equipped loadout '#{@loadout.name}'." }
      format.json { render :show, status: :ok, location: @loadout }
    end
  end

  def destroy
    name = @loadout.name
    @loadout.destroy!
    @character.loadouts.reload

    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: turbo_stream.replace(
          "character_loadouts_bar",
          partial: "characters/loadouts",
          locals: { character: @character }
        )
      end
      format.html { redirect_to character_path(@character), notice: "Deleted loadout '#{name}'.", status: :see_other }
      format.json { head :no_content }
    end
  end

  # PATCH/PUT /loadouts/1 or /loadouts/1.json
  def update
    respond_to do |format|
      if @loadout.update(loadout_params)
        format.html { redirect_to @loadout, notice: "Loadout was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @loadout }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @loadout.errors, status: :unprocessable_entity }
      end
    end
  end

  private
    def set_character
      @character = Character.find(params.expect(:character_id))
    end

    def set_loadout
      @loadout = @character.loadouts.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def loadout_params
      params.expect(loadout: [ :character_id, :name ])
    end
end
