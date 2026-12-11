class CharacterFeatsController < ApplicationController
  before_action :set_character
  before_action :require_character_access!

  def create
    @character_feat = @character.character_feats.new(character_feat_params)

    if @character_feat.save
      redirect_to character_path(@character), notice: "Added feat '#{@character_feat.feat.name}'."
    else
      redirect_to character_path(@character), alert: @character_feat.errors.full_messages.to_sentence
    end
  end

  def destroy
    @character_feat = @character.character_feats.find(params.expect(:id))
    name = @character_feat.feat.name
    @character_feat.destroy!
    redirect_to character_path(@character), notice: "Removed feat '#{name}'.", status: :see_other
  end

  private

  def set_character
    @character = Character.find(params.expect(:character_id))
  end

  def character_feat_params
    params.expect(character_feat: [ :feat_id, :notes ])
  end
end
