class CharacterAssetsController < ApplicationController
  before_action :set_character
  before_action :authorize_character_owner!
  before_action :set_character_asset, only: [ :update, :destroy, :withdraw ]

  def create
    @asset = @character.character_assets.build(character_asset_params)

    respond_to do |format|
      if @asset.save
        format.turbo_stream { render turbo_stream: asset_response_streams(@asset.vehicle) }
        format.html { redirect_back fallback_location: @character, notice: "#{@asset.name} added." }
      else
        format.turbo_stream { redirect_back fallback_location: @character, alert: @asset.errors.full_messages.to_sentence }
        format.html { redirect_back fallback_location: @character, alert: @asset.errors.full_messages.to_sentence }
      end
    end
  end

  def update
    previous_vehicle = @asset.vehicle

    respond_to do |format|
      if @asset.update(character_asset_params)
        target_vehicle = @asset.vehicle || previous_vehicle
        format.turbo_stream { render turbo_stream: asset_response_streams(target_vehicle) }
        format.html { redirect_back fallback_location: @character, notice: "#{@asset.name} updated." }
      else
        format.turbo_stream { redirect_back fallback_location: @character, alert: @asset.errors.full_messages.to_sentence }
        format.html { redirect_back fallback_location: @character, alert: @asset.errors.full_messages.to_sentence }
      end
    end
  end

  def destroy
    name = @asset.name
    target_vehicle = @asset.vehicle
    @asset.destroy

    respond_to do |format|
      format.turbo_stream { render turbo_stream: asset_response_streams(target_vehicle) }
      format.html { redirect_back fallback_location: @character, notice: "#{name} removed." }
    end
  end


  def deposit
    amount = params[:amount].to_f

    if amount <= 0
      return redirect_to(@character, alert: "Enter a gold amount greater than 0 to deposit.")
    end

    if amount > @character.gold.to_f
      return redirect_to(@character, alert: "You only have #{helpers.number_with_precision(@character.gold, precision: 2, strip_insignificant_zeros: true)} gp in your purse.")
    end

    Character.transaction do
      @character.update!(gold: @character.gold.to_f - amount)

      vault_asset = @character.character_assets.find_or_initialize_by(
        name: "Vault Reserve — Gold Pieces (gp)",
        category: "Treasury & Banking",
        unit_value: 1.0
      )
      vault_asset.quantity = vault_asset.quantity.to_i + amount.round
      vault_asset.notes ||= "Stored in bank, guild vault, or stronghold treasury (0 lbs carried)"
      vault_asset.save!
    end

    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: [
          turbo_stream.update("gold_purse_section", partial: "characters/gold", locals: { character: @character }),
          *refresh_assets_streams
        ]
      end
      format.html { redirect_to @character, notice: "Deposited #{helpers.number_with_precision(amount, precision: 2, strip_insignificant_zeros: true)} gp into Treasury." }
    end
  end

  def withdraw
    amount_gp = params[:amount].to_f
    total_available_gp = @asset.quantity.to_i * @asset.unit_value.to_f

    if amount_gp <= 0
      return redirect_to(@character, alert: "Enter a gold amount greater than 0 to withdraw.")
    end

    if amount_gp > total_available_gp
      formatted_max = helpers.number_with_precision(total_available_gp, precision: 2, strip_insignificant_zeros: true)
      return redirect_to(@character, alert: "That reserve only holds #{formatted_max} gp.")
    end

    Character.transaction do
      @character.update!(gold: @character.gold.to_f + amount_gp)

      remaining_gp = total_available_gp - amount_gp
      if remaining_gp <= 0
        @asset.destroy!
      elsif @asset.unit_value.to_f == 1.0
        @asset.update!(quantity: remaining_gp.round)
      else
        @asset.update!(quantity: 1, unit_value: remaining_gp)
      end
    end

    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: [
          turbo_stream.update("gold_purse_section", partial: "characters/gold", locals: { character: @character }),
          *refresh_assets_streams
        ]
      end
      format.html do
        formatted_gp = helpers.number_with_precision(amount_gp, precision: 2, strip_insignificant_zeros: true)
        redirect_to @character, notice: "Withdrew #{formatted_gp} gp to your purse."
      end
    end
  end


  private

  def set_character
    @character = Character.find(params[:character_id])
  end

  def set_character_asset
    @asset = @character.character_assets.find(params[:id])
  end

  def authorize_character_owner!
    unless Current.user&.dm? || @character.user == Current.user
      redirect_to @character, alert: "You are not authorized to manage this character's property."
    end
  end

  def character_asset_params
    params.require(:character_asset).permit(:name, :category, :quantity, :unit_value, :unit_weight_lbs, :vehicle_id, :notes)
  end

  def asset_response_streams(vehicle = nil)
    if vehicle.present? && params[:context] == "vehicle"
      vehicle.reload
      [
        turbo_stream.update(
          "vehicle_capacity_grid",
          partial: "vehicles/capacity_grid",
          locals: { vehicle: vehicle }
        ),
        turbo_stream.update(
          "vehicle_cargo_board",
          partial: "vehicles/cargo_board",
          locals: { vehicle: vehicle, character: @character }
        )
      ]
    else
      refresh_assets_streams
    end
  end

  def refresh_assets_streams
    assets = @character.character_assets.reload
    treasury_gp        = assets.select { |a| a.category == "Treasury & Banking" }.sum { |a| a.quantity.to_i * a.unit_value.to_f }
    property_assets_gp = assets.reject { |a| a.category == "Treasury & Banking" }.sum { |a| a.quantity.to_i * a.unit_value.to_f }
    total_assets_gp    = treasury_gp + property_assets_gp
    purse_gp           = @character.gold.to_f
    carried_coin_lbs   = @character.carried_coin_weight_lbs
    gear_net_worth_gp  = @character.character_items.includes(:item, :special_abilities).sum(&:total_cost).to_f
    total_net_worth_gp = gear_net_worth_gp + purse_gp + total_assets_gp

    formatted_assets_gp = helpers.number_with_precision(total_assets_gp, precision: 2, strip_insignificant_zeros: true, delimiter: ",")

    [
      turbo_stream.action(
        :set_attribute,
        "character_sheet_root",
        attribute: "data-character-sheet-encumbrance-value",
        value: @character.encumbrance_penalties.to_json
      ),
      turbo_stream.update(
        "character_card_section",
        partial: "characters/character_card",
        locals: { character: @character }
      ),
      turbo_stream.update(
        "property_assets_header_summary",
        helpers.safe_join([
          "Property & Assets (#{assets.size}) ",
          helpers.content_tag(:span, "— #{formatted_assets_gp} gp", class: "ml-2 font-mono text-xs font-normal normal-case tracking-normal text-amber-300")
        ])
      ),
      turbo_stream.update(
        "encumbrance_section",
        partial: "characters/encumbrance",
        locals: { character: @character }
      ),
      turbo_stream.update(
        "wealth_breakdown_bar",
        partial: "characters/wealth_breakdown",
        locals: {
          purse_gp: purse_gp,
          carried_coin_lbs: carried_coin_lbs,
          treasury_gp: treasury_gp,
          gear_net_worth_gp: gear_net_worth_gp,
          property_assets_gp: property_assets_gp,
          total_net_worth_gp: total_net_worth_gp
        }
      ),
      turbo_stream.update(
        "property_assets_body",
        partial: "characters/property_assets",
        locals: { character: @character }
      )
    ]
  end
end
