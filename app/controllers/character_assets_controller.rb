class CharacterAssetsController < ApplicationController
  before_action :set_character
  before_action :authorize_character_owner!
  before_action :set_character_asset, only: [ :update, :destroy ]

  def create
    @asset = @character.character_assets.build(asset_params)

    respond_to do |format|
      if @asset.save
        format.turbo_stream { render turbo_stream: refresh_assets_streams }
        format.html { redirect_to @character, notice: "#{@asset.name} added to Property & Assets." }
      else
        format.turbo_stream { render turbo_stream: refresh_assets_streams, status: :unprocessable_entity }
        format.html { redirect_to @character, alert: @asset.errors.full_messages.to_sentence }
      end
    end
  end

  def update
    @asset = @character.character_assets.find(params[:id])
    if @asset.update(asset_params)
        format.turbo_stream { render turbo_stream: refresh_assets_streams }
        format.html { redirect_to @character, notice: "#{@asset.name} updated." }
    else
        format.turbo_stream { render turbo_stream: refresh_assets_streams, status: :unprocessable_entity }
        format.html { redirect_to @character, alert: @asset.errors.full_messages.to_sentence }
    end
  end

  def destroy
    @asset = @character.character_assets.find(params[:id])
    name = @asset.name
    @asset.destroy

    respond_to do |format|
      format.turbo_stream { render turbo_stream: refresh_assets_streams }
      format.html { redirect_to @character, notice: "#{name} removed from Property & Assets." }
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

  def asset_params
    params.expect(character_asset: [ :name, :category, :quantity, :unit_value, :notes ])
  end

  def refresh_assets_streams
    assets = @character.character_assets.reload
    total_gp = assets.sum { |a| a.quantity.to_i * a.unit_value.to_f }
    formatted_gp = helpers.number_with_precision(total_gp, precision: 2, strip_insignificant_zeros: true)

    [
      turbo_stream.update(
        "property_assets_header_summary",
        helpers.safe_join([
          "Property & Assets (#{assets.size}) ",
          helpers.content_tag(:span, "— #{formatted_gp} gp", class: "ml-2 font-mono text-xs font-normal normal-case tracking-normal text-amber-300")
        ])
      ),
      turbo_stream.update(
        "property_assets_body",
        partial: "characters/property_assets",
        locals: { character: @character }
      )
    ]
  end
end
