class LoadoutsController < ApplicationController
  before_action :set_loadout, only: %i[ show edit update destroy ]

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
    @loadout = Loadout.new(loadout_params)

    respond_to do |format|
      if @loadout.save
        format.html { redirect_to @loadout, notice: "Loadout was successfully created." }
        format.json { render :show, status: :created, location: @loadout }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @loadout.errors, status: :unprocessable_entity }
      end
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

  # DELETE /loadouts/1 or /loadouts/1.json
  def destroy
    @loadout.destroy!

    respond_to do |format|
      format.html { redirect_to loadouts_path, notice: "Loadout was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_loadout
      @loadout = Loadout.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def loadout_params
      params.expect(loadout: [ :character_id, :name ])
    end
end
