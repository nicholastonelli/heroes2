class SpecialAbilitiesController < ApplicationController
  before_action :set_special_ability, only: %i[ edit update destroy ]
  before_action :require_dm!, except: %i[ index ]


  def index
    @special_abilities = SpecialAbility.order(:category, :bonus_equivalent, :name)
  end

  def new
    @special_ability = SpecialAbility.new
  end

  def edit
  end

  def create
    @special_ability = SpecialAbility.new(special_ability_params)

    if @special_ability.save
      redirect_to special_abilities_path, notice: "Created '#{@special_ability.name}'."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @special_ability.update(special_ability_params)
      redirect_to special_abilities_path, notice: "Updated '#{@special_ability.name}'.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    name = @special_ability.name
    if @special_ability.destroy
      redirect_to special_abilities_path, notice: "Deleted '#{name}'.", status: :see_other
    else
      redirect_to special_abilities_path, alert: @special_ability.errors.full_messages.to_sentence, status: :see_other
    end
  end
  private

  def set_special_ability
    @special_ability = SpecialAbility.find(params.expect(:id))
  end

  def special_ability_params
    permitted = params.expect(special_ability: [ :name, :category, :bonus_equivalent, :description ])
    permitted[:modifiers] = parsed_modifiers if params.key?(:modifiers)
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
