class CharacterFeatsController < ApplicationController
  before_action :set_character
  before_action :require_character_access!

  def create
    @character_feat = @character.character_feats.new(character_feat_params)

    respond_to do |format|
      if @character_feat.save
        format.turbo_stream { render turbo_stream: feat_update_streams }
        format.html { redirect_to character_path(@character), notice: "Added feat '#{@character_feat.feat.name}'." }
      else
        format.turbo_stream { redirect_to character_path(@character), alert: @character_feat.errors.full_messages.to_sentence }
        format.html { redirect_to character_path(@character), alert: @character_feat.errors.full_messages.to_sentence }
      end
    end
  end

  def destroy
    @character_feat = @character.character_feats.find(params.expect(:id))
    name = @character_feat.feat.name
    @character_feat.destroy!

    respond_to do |format|
      format.turbo_stream { render turbo_stream: feat_update_streams }
      format.html { redirect_to character_path(@character), notice: "Removed feat '#{name}'.", status: :see_other }
    end
  end

  private

  def set_character
    @character = Character.find(params.expect(:character_id))
  end

  def character_feat_params
    params.expect(character_feat: [ :feat_id, :notes ])
  end

  def feat_update_streams
    @character.feats.reload
    @character.character_feats.reload

    learned_feats_data = @character.character_feats.includes(:feat).map do |cf|
      {
        name: cf.feat.name,
        key: cf.feat.key,
        notes: cf.notes,
        modifiers: Array(cf.feat.modifiers)
      }
    end

    [
      turbo_stream.action(
        :set_attribute,
        "character_sheet_root",
        "",
        attribute: "data-character-sheet-feats-value",
        value: learned_feats_data.to_json
      ),
      turbo_stream.update(
        "character_feats_header_summary",
        "Character Feats (#{@character.character_feats.size})"
      ),
      turbo_stream.update(
        "character_feats_body",
        partial: "characters/character_feats_body",
        locals: { character: @character }
      ),
      turbo_stream.update(
        "combat_options_section",
        partial: "characters/combat_options",
        locals: { character: @character }
      )
    ]
  end
end
