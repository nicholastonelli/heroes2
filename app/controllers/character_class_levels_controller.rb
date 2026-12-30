class CharacterClassLevelsController < ApplicationController
  before_action :set_character
  before_action :require_character_access!
  before_action :set_class_level, only: %i[ update destroy ]

  def create
    @class_level = @character.character_class_levels.new(class_level_params)

    respond_to do |format|
      if @class_level.save
        format.turbo_stream { render turbo_stream: class_update_streams }
        format.html { redirect_to character_path(@character), notice: "Added #{@class_level.name} #{@class_level.level}." }
      else
        format.turbo_stream { redirect_to character_path(@character), alert: @class_level.errors.full_messages.to_sentence }
        format.html { redirect_to character_path(@character), alert: @class_level.errors.full_messages.to_sentence }
      end
    end
  end

  def update
    attrs = class_level_params.to_h

    # Support adding/removing Ranger Favored Enemy entries cleanly
    if params[:add_favored_enemy].present?
      creature = params[:favored_enemy_type].to_s.strip.downcase
      bonus    = params[:favored_enemy_bonus].to_i
      if creature.present? && bonus > 0
        existing = Array(@class_level.choices).reject { |c| c["creature_type"] == creature }
        existing << {
          "stat" => "favored_enemy",
          "creature_type" => creature,
          "value" => bonus,
          "name" => "Favored Enemy (#{creature.titleize} +#{bonus})"
        }
        attrs["choices"] = existing
      end
    elsif params[:remove_favored_enemy].present?
      target = params[:remove_favored_enemy].to_s
      attrs["choices"] = Array(@class_level.choices).reject { |c| c["creature_type"] == target }
    end

    respond_to do |format|
      if @class_level.update(attrs)
        format.turbo_stream { render turbo_stream: class_update_streams }
        format.html { redirect_to character_path(@character), notice: "Updated #{@class_level.name}." }
      else
        format.turbo_stream { redirect_to character_path(@character), alert: @class_level.errors.full_messages.to_sentence }
        format.html { redirect_to character_path(@character), alert: @class_level.errors.full_messages.to_sentence }
      end
    end
  end

  def destroy
    name = @class_level.name
    @class_level.destroy!

    respond_to do |format|
      format.turbo_stream { render turbo_stream: class_update_streams }
      format.html { redirect_to character_path(@character), notice: "Removed class '#{name}'.", status: :see_other }
    end
  end

  private

  def set_character
    @character = Character.find(params.expect(:character_id))
  end

  def set_class_level
    @class_level = @character.character_class_levels.find(params.expect(:id))
  end

  def class_level_params
    params.fetch(:character_class_level, {}).permit(:character_class_id, :level, :notes)
  end

  def class_update_streams
    @character.character_class_levels.reload

    [
      turbo_stream.update(
        "character_classes_header_summary",
        "Character Classes (#{@character.class_summary})"
      ),
      turbo_stream.update(
        "character_classes_body",
        partial: "characters/character_classes_body",
        locals: { character: @character }
      ),
      turbo_stream.update(
        "character_card_section",
        partial: "characters/character_card",
        locals: { character: @character }
      )
    ]
  end
end
