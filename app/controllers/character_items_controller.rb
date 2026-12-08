class CharacterItemsController < ApplicationController
  before_action :set_character_item, only: %i[ show edit update destroy ]

  # GET /character_items or /character_items.json
  def index
    @character_items = CharacterItem.all
  end

  # GET /character_items/1 or /character_items/1.json
  def show
  end

  # GET /character_items/new
  def new
    @character_item = CharacterItem.new
  end

  # GET /character_items/1/edit
  def edit
  end

  # POST /character_items or /character_items.json
  def create
    @character_item = CharacterItem.new(character_item_params)

    respond_to do |format|
      if @character_item.save
        format.html { redirect_to @character_item, notice: "Character item was successfully created." }
        format.json { render :show, status: :created, location: @character_item }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @character_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /character_items/1 or /character_items/1.json
  def update
    respond_to do |format|
      if @character_item.update(character_item_params)
        format.html { redirect_to @character_item, notice: "Character item was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @character_item }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @character_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /character_items/1 or /character_items/1.json
  def destroy
    @character_item.destroy!

    respond_to do |format|
      format.html { redirect_to character_items_path, notice: "Character item was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_character_item
      @character_item = CharacterItem.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def character_item_params
      params.expect(character_item: [ :character_id, :item_id, :custom_name, :quantity, :charges, :custom_modifiers, :notes ])
    end
end
