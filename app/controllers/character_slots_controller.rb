class CharacterSlotsController < ApplicationController
  before_action :set_character_slot, only: %i[ show edit update destroy ]

  # GET /character_slots or /character_slots.json
  def index
    @character_slots = CharacterSlot.all
  end

  # GET /character_slots/1 or /character_slots/1.json
  def show
  end

  # GET /character_slots/new
  def new
    @character_slot = CharacterSlot.new
  end

  # GET /character_slots/1/edit
  def edit
  end

  # POST /character_slots or /character_slots.json
  def create
    @character_slot = CharacterSlot.new(character_slot_params)

    respond_to do |format|
      if @character_slot.save
        format.html { redirect_to @character_slot, notice: "Character slot was successfully created." }
        format.json { render :show, status: :created, location: @character_slot }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @character_slot.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /character_slots/1 or /character_slots/1.json
  def update
    @character = Character.find(params[:character_id])
    return require_character_access! unless can_manage_character?(@character)
    respond_to do |format|
      if @character_slot.update(character_slot_params)
        format.html { redirect_to @character_slot, notice: "Character slot was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @character_slot }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @character_slot.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /character_slots/1 or /character_slots/1.json
  def destroy
    @character_slot.destroy!

    respond_to do |format|
      format.html { redirect_to character_slots_path, notice: "Character slot was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_character_slot
      @character_slot = CharacterSlot.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def character_slot_params
      params.expect(character_slot: [ :character_id, :slot_type_id, :character_item_id ])
    end
end
