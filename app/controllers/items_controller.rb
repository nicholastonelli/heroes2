class ItemsController < ApplicationController
  before_action :set_item, only: %i[ show edit update destroy ]
  before_action :require_dm!, except: %i[ index show ]

  # GET /items or /items.json
  def index
    @items = Item.order(:slot_category, :name)
  end

  # GET /items/1 or /items/1.json
  def show
  end

  # GET /items/new
  def new
    @item = Item.new
  end

  # GET /items/1/edit
  def edit
  end

  def create
  @item = Item.new(item_params)

  respond_to do |format|
    if @item.save
      format.html { redirect_to @item, notice: "Item was successfully created." }
      format.json { render :show, status: :created, location: @item }
    else
      format.html { render :new, status: :unprocessable_entity }
      format.json { render json: @item.errors, status: :unprocessable_entity }
    end
  end
end

  def update
    respond_to do |format|
      if @item.update(item_params)
        format.html { redirect_to @item, notice: "Item was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @item }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @item.errors, status: :unprocessable_entity }
      end
    end
  end


  # DELETE /items/1 or /items/1.json
  def destroy
    @item.destroy!

    respond_to do |format|
      format.html { redirect_to items_path, notice: "Item was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def set_item
    @item = Item.find(params.expect(:id))
  end

  def item_params
    permitted = params.expect(item: [ :name, :description, :slot_category, :cost ])
    permitted[:slot_category] = nil if permitted[:slot_category].blank?
    permitted[:base_modifiers] = parsed_modifiers if params.key?(:modifiers)
    permitted
  end

  def parsed_modifiers
    permitted_mods = params.permit(modifiers: [ :stat, :type, :value ])[:modifiers]
    return [] unless permitted_mods

    permitted_mods.to_h.values.filter_map do |row|
      stat = row[:stat].to_s.strip
      raw_val = row[:value].to_s.strip
      next if stat.blank? || raw_val.blank?

      bonus_type = row[:type].to_s.strip.presence || "untyped"
      typed_value =
        case raw_val
        when "true" then true
        when "false" then false
        when /\A-?\d+\z/ then raw_val.to_i
        else raw_val
        end

      { "stat" => stat, "type" => bonus_type, "value" => typed_value }
    end
  end
end
