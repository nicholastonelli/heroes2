class CharacterItemsController < ApplicationController
  before_action :set_character
  before_action :set_character_item, only: %i[ show edit update destroy ]

  # GET /characters/:character_id/character_items
  def index
    @character_items = @character.character_items
  end

  # GET /characters/:character_id/character_items/1
  def show
  end

  # GET /characters/:character_id/character_items/new
  def new
    @character_item = @character.character_items.new
  end

  # GET /characters/:character_id/character_items/1/edit
  def edit
  end

  # POST /characters/:character_id/character_items
  def create
    @character_item = @character.character_items.new(character_item_params)

    enhancement = params[:enhancement_bonus].to_i
    if enhancement > 0 && @character_item.item.present?
      if @character_item.item.shield?
        @character_item.custom_modifiers = [
          { "stat" => "armor_class", "type" => "shield_enhancement", "value" => enhancement }
        ]
      elsif @character_item.item.slot_category == "weapon"
        @character_item.custom_modifiers = [
          { "stat" => "attack_roll", "type" => "enhancement", "value" => enhancement },
          { "stat" => "damage_roll", "type" => "enhancement", "value" => enhancement }
        ]
      elsif @character_item.item.slot_category == "body"
        @character_item.custom_modifiers = [
          { "stat" => "armor_class", "type" => "armor_enhancement", "value" => enhancement }
        ]
      end
    end

    respond_to do |format|
      if @character_item.save
        format.html { redirect_to character_path(@character), notice: "Added #{@character_item.display_name} to inventory." }
        format.json { render :show, status: :created, location: [@character, @character_item] }
      else
        format.html { redirect_to character_path(@character), alert: @character_item.errors.full_messages.to_sentence }
        format.json { render json: @character_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /characters/:character_id/character_items/1
  def update
    respond_to do |format|
      if @character_item.update(character_item_params)
        format.html { redirect_to character_path(@character), notice: "Item updated.", status: :see_other }
        format.json { render :show, status: :ok, location: [@character, @character_item] }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @character_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /characters/:character_id/character_items/1
  def destroy
    name = @character_item.display_name
    @character_item.destroy!

    respond_to do |format|
      format.html { redirect_to character_path(@character), notice: "Removed #{name} from inventory.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

    def set_character
      @character = Character.find(params.expect(:character_id))
    end

    def set_character_item
      @character_item = @character.character_items.find(params.expect(:id))
    end

    def character_item_params
      params.expect(character_item: [ :item_id, :custom_name, :quantity, :charges, :notes ])
    end
end
