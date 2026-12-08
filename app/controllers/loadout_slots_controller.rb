class LoadoutSlotsController < ApplicationController
  before_action :set_loadout_slot, only: %i[ show edit update destroy ]

  # GET /loadout_slots or /loadout_slots.json
  def index
    @loadout_slots = LoadoutSlot.all
  end

  # GET /loadout_slots/1 or /loadout_slots/1.json
  def show
  end

  # GET /loadout_slots/new
  def new
    @loadout_slot = LoadoutSlot.new
  end

  # GET /loadout_slots/1/edit
  def edit
  end

  # POST /loadout_slots or /loadout_slots.json
  def create
    @loadout_slot = LoadoutSlot.new(loadout_slot_params)

    respond_to do |format|
      if @loadout_slot.save
        format.html { redirect_to @loadout_slot, notice: "Loadout slot was successfully created." }
        format.json { render :show, status: :created, location: @loadout_slot }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @loadout_slot.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /loadout_slots/1 or /loadout_slots/1.json
  def update
    respond_to do |format|
      if @loadout_slot.update(loadout_slot_params)
        format.html { redirect_to @loadout_slot, notice: "Loadout slot was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @loadout_slot }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @loadout_slot.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /loadout_slots/1 or /loadout_slots/1.json
  def destroy
    @loadout_slot.destroy!

    respond_to do |format|
      format.html { redirect_to loadout_slots_path, notice: "Loadout slot was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_loadout_slot
      @loadout_slot = LoadoutSlot.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def loadout_slot_params
      params.expect(loadout_slot: [ :loadout_id, :slot_type_id, :character_item_id ])
    end
end
