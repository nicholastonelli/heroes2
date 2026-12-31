class CharacterClassesController < ApplicationController
  before_action :set_character_class, only: %i[ show edit update destroy ]
  before_action :require_dm!, except: %i[ index show ]

  def index
    @character_classes = CharacterClass.order(:category, :name)
    @base_classes      = @character_classes.select { |cc| cc.category == "Base" }
    @prestige_classes  = @character_classes.select { |cc| cc.category == "Prestige" }
    @other_classes     = @character_classes.reject { |cc| %w[Base Prestige].include?(cc.category) }
  end

  def show
  end

  def new
    @character_class = CharacterClass.new
  end

  def edit
  end

  def create
    @character_class = CharacterClass.new(character_class_params)

    if @character_class.save
      redirect_to @character_class, notice: "Character class '#{@character_class.name}' was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @character_class.update(character_class_params)
      redirect_to @character_class, notice: "Character class '#{@character_class.name}' was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @character_class.destroy!
    redirect_to character_classes_path, notice: "Character class was successfully destroyed.", status: :see_other
  end

  private

  def set_character_class
    @character_class = CharacterClass.find(params.expect(:id))
  end

  def character_class_params
    params.expect(character_class: [
      :name, :key, :category, :hit_die, :bab_progression,
      :fort_progression, :ref_progression, :will_progression,
      :skill_points_per_level, :prerequisites, :description
    ])
  end
end
