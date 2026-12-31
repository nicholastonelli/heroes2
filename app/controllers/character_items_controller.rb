class CharacterItemsController < ApplicationController
  before_action :set_character, except: [ :index, :show ]
  before_action :require_character_access!
  before_action :set_character_item, only: %i[ edit update destroy consume ]


  # GET /characters/:character_id/character_items
  def index
    @character = Character.find_by(id: params[:character_id]) if params[:character_id].present?
    scope = @character.present? ? @character.character_items : CharacterItem.all
    scope = scope.joins(:item, :character).includes(:character, :item, :special_abilities, character_slot: :slot_type)

    if params[:q].present?
      term = "%#{ActiveRecord::Base.sanitize_sql_like(params[:q].strip)}%"
      scope = scope.where("character_items.custom_name LIKE :q OR items.name LIKE :q OR character_items.notes LIKE :q", q: term)
    end

    if params[:slot_category].present?
      if params[:slot_category] == "unslotted"
        scope = scope.where(items: { slot_category: [ nil, "" ] })
      else
        scope = scope.where(items: { slot_category: params[:slot_category] })
      end
    end

    case params[:status]
    when "equipped"
      scope = scope.joins(:character_slot)
    when "unequipped"
      scope = scope.left_outer_joins(:character_slot).where(character_slots: { id: nil })
    end

    @character_items = scope.order(
          "characters.name" => :asc,
          Arel.sql("COALESCE(NULLIF(character_items.custom_name, ''), items.name)") => :asc
        )
    @characters = Character.order(:name)
    @slot_categories = Item.where.not(slot_category: [ nil, "" ]).distinct.order(:slot_category).pluck(:slot_category)
  end

  # GET /characters/:character_id/character_items/1
  def show
    @character = Character.find(params[:character_id]) if params[:character_id].present?
    scope = @character ? @character.character_items : CharacterItem.all
    @character_item = scope.includes(:character, :item, :special_abilities, character_slot: :slot_type)
                           .find(params[:id])
    @character ||= @character_item.character
  end

  # GET /characters/:character_id/character_items/new
  def new
    @character_item = @character.character_items.new
  end

  # GET /characters/:character_id/character_items/1/edit
  def edit
    @items = Item.order(:name)
    @special_abilities = SpecialAbility.where(category: @character_item.gear_type).order(:name) if @character_item.gear_type.present?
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
      added_qty = [ new_item.quantity.to_i, 1 ].max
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
    attrs = character_item_params.to_h
    enhancement_types = %w[enhancement armor_enhancement shield_enhancement]
    selected_item = Item.find_by(id: attrs["item_id"]) || @character_item.item

    if params.key?(:enhancement_bonus) || params.key?(:custom_modifier_rows)
      enhancement_mods =
        if params.key?(:enhancement_bonus)
          enhancement = params[:enhancement_bonus].to_i.clamp(0, 5)
          build_enhancement_modifiers(selected_item, enhancement)
        else
          Array(@character_item.custom_modifiers).select { |m| enhancement_types.include?(m["type"]) }
        end

      extra_mods =
        if params.key?(:custom_modifier_rows)
          parse_custom_modifier_rows(params[:custom_modifier_rows], enhancement_types)
        else
          Array(@character_item.custom_modifiers).reject { |m| enhancement_types.include?(m["type"]) }
        end

      attrs["custom_modifiers"] = enhancement_mods + extra_mods
    end

    respond_to do |format|
      if @character_item.update(attrs)
        format.html do
          redirect_to character_character_item_path(@character, @character_item),
                      notice: "#{@character_item.display_name} updated."
        end
        format.turbo_stream do
          redirect_to character_character_item_path(@character, @character_item),
                      notice: "#{@character_item.display_name} updated."
        end
      else
        @items = Item.order(:name)
        @special_abilities = SpecialAbility.where(category: @character_item.gear_type).order(:name) if @character_item.gear_type.present?
        format.html { render :edit, status: :unprocessable_entity }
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

  def build_enhancement_modifiers(selected_item, enhancement)
    return [] unless enhancement > 0 && selected_item.present?

    if selected_item.shield?
      [ { "stat" => "armor_class", "type" => "shield_enhancement", "value" => enhancement } ]
    elsif selected_item.slot_category == "body"
      [ { "stat" => "armor_class", "type" => "armor_enhancement", "value" => enhancement } ]
    elsif selected_item.slot_category == "weapon"
      [
        { "stat" => "attack_roll", "type" => "enhancement", "value" => enhancement },
        { "stat" => "damage_roll", "type" => "enhancement", "value" => enhancement }
      ]
    else
      []
    end
  end

    def parse_custom_modifier_rows(rows, excluded_types)
      Array(rows).filter_map do |row|
        stat = row[:stat].to_s.strip
        type = row[:type].to_s.strip
        raw_val = row[:value].to_s.strip
        next if stat.blank? || raw_val.blank? || excluded_types.include?(type)

        parsed_val =
          if raw_val.match?(/\A[+-]?\d+\z/)
            raw_val.to_i
          elsif raw_val.match?(/\A[+-]?\d+\.\d+\z/)
            raw_val.to_f
          elsif raw_val == "true"
            true
          elsif raw_val == "false"
            false
          else
            raw_val
          end

        entry = { "stat" => stat, "value" => parsed_val }
        entry["type"] = type if type.present?
        entry
      end
    end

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
      selected_item = Item.find_by(id: permitted[:item_id]) || @character_item&.item

      expected_category =
        if selected_item&.shield?
          "shield"
        elsif selected_item&.slot_category == "body"
          "armor"
        elsif selected_item&.slot_category == "weapon"
          "weapon"
        end

      if expected_category && permitted.key?(:special_ability_ids)
        submitted_ids = Array(permitted[:special_ability_ids]).reject(&:blank?)
        permitted[:special_ability_ids] = SpecialAbility.where(id: submitted_ids, category: expected_category).pluck(:id).map(&:to_s)
      else
        permitted.delete(:special_ability_ids)
      end

      permitted
    end
end
