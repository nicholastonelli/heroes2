class CharacterItemsController < ApplicationController
  before_action :set_character
  before_action :require_character_access!
  before_action :set_character_item, only: %i[ show edit update destroy consume ]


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
    new_item = @character.character_items.new(character_item_params)

    enhancement = params[:enhancement_bonus].to_i
    if enhancement > 0 && new_item.item.present?
      if new_item.item.shield?
        new_item.custom_modifiers = [
          { "stat" => "armor_class", "type" => "shield_enhancement", "value" => enhancement }
        ]
      elsif new_item.item.slot_category == "weapon"
        new_item.custom_modifiers = [
          { "stat" => "attack_roll", "type" => "enhancement", "value" => enhancement },
          { "stat" => "damage_roll", "type" => "enhancement", "value" => enhancement }
        ]
      elsif new_item.item.slot_category == "body"
        new_item.custom_modifiers = [
          { "stat" => "armor_class", "type" => "armor_enhancement", "value" => enhancement }
        ]
      end
    end

    item_cost = new_item.total_cost

    if params[:pay_with_gold] == "1"
      if @character.gold < item_cost
        redirect_to character_path(@character), alert: "Not enough gold! Needs #{new_item.formatted_cost}, but #{@character.name} only has #{@character.gold} gp."
        return
      end
      @character.update!(gold: @character.gold - item_cost)
    end

    # Check if an identical unequipped stack already exists in the backpack
    existing_stack = find_matching_backpack_stack(new_item)

    if existing_stack
      added_qty = [new_item.quantity.to_i, 1].max
      existing_stack.update!(quantity: existing_stack.quantity.to_i + added_qty)
      redirect_to character_path(@character), notice: "Added #{added_qty}x #{existing_stack.display_name} (now x#{existing_stack.quantity})."
    elsif new_item.save
      redirect_to character_path(@character), notice: "Added #{new_item.display_name} to inventory."
    else
      redirect_to character_path(@character), alert: new_item.errors.full_messages.to_sentence
    end
  end

  # PATCH/PUT /characters/:character_id/character_items/:id
  def update
    @character_item.assign_attributes(character_item_params)
    apply_enhancement_bonus(@character_item) if params.key?(:enhancement_bonus)

    if @character_item.save
      redirect_to character_path(@character), notice: "Updated #{@character_item.display_name}.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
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

  # POST /characters/:character_id/character_items/:id/consume
  def consume
    name = @character_item.display_name
    remaining_qty = @character_item.quantity.to_i - 1

    @character_item.consume!

    notice_msg =
      if remaining_qty > 0
        "Used #{name} (#{remaining_qty} remaining)."
      else
        "Used your last #{name}!"
      end

    redirect_to character_path(@character), notice: notice_msg
  end

  private

    def apply_enhancement_bonus(record)
      enhancement = params[:enhancement_bonus].to_i

      # Remove any prior enhancement entries before applying the new level
      remaining_mods = Array(record.custom_modifiers).reject do |m|
        %w[enhancement armor_enhancement shield_enhancement].include?(m["type"])
      end

      if enhancement > 0 && record.item.present?
        if record.item.shield?
          remaining_mods << { "stat" => "armor_class", "type" => "shield_enhancement", "value" => enhancement }
        elsif record.item.slot_category == "weapon"
          remaining_mods << { "stat" => "attack_roll", "type" => "enhancement", "value" => enhancement }
          remaining_mods << { "stat" => "damage_roll", "type" => "enhancement", "value" => enhancement }
        elsif record.item.slot_category == "body"
          remaining_mods << { "stat" => "armor_class", "type" => "armor_enhancement", "value" => enhancement }
        end
      end

      record.custom_modifiers = remaining_mods
    end


    def find_matching_backpack_stack(new_item)
      return nil unless new_item.item&.slot_category.nil?

      normalized_name = new_item.custom_name.to_s.strip.presence
      @character.backpack_items.find do |ci|
        ci.item_id == new_item.item_id &&
          ci.custom_name.to_s.strip.presence == normalized_name &&
          Array(ci.custom_modifiers) == Array(new_item.custom_modifiers)
      end
    end

    def set_character
      @character = Character.find(params.expect(:character_id))
    end

    def set_character_item
      @character_item = @character.character_items.find(params.expect(:id))
    end

    def character_item_params
      permitted = params.expect(character_item: [ :item_id, :custom_name, :quantity, :charges, :notes, :cost, special_ability_ids: [] ])
      selected_item = Item.find_by(id: permitted[:item_id])

      expected_category =
        if selected_item&.shield?
          "shield"
        elsif selected_item&.slot_category == "body"
          "armor"
        elsif selected_item&.slot_category == "weapon"
          "weapon"
        end

      if expected_category && permitted[:special_ability_ids].present?
        valid_ids = SpecialAbility.where(id: permitted[:special_ability_ids], category: expected_category).pluck(:id).map(&:to_s)
        permitted[:special_ability_ids] = valid_ids
      else
        permitted.delete(:special_ability_ids)
      end

      permitted
    end
end
