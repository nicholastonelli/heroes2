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

    if @loadout.save
      @loadout.save_current_gear!
      redirect_to character_path(@character), notice: "Saved loadout '#{@loadout.name}'."
    else
      redirect_to character_path(@character), alert: @loadout.errors.full_messages.to_sentence
    end
  end

  def equip
    @loadout.equip!
    redirect_to character_path(@character), notice: "Equipped loadout '#{@loadout.name}'."
  end

  def destroy
    name = @loadout.name
    @loadout.destroy!
    redirect_to character_path(@character), notice: "Deleted loadout '#{name}'.", status: :see_other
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
