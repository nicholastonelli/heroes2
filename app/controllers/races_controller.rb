class RacesController < ApplicationController
  before_action :set_race, only: %i[ show edit update destroy ]
  before_action :require_dm!, except: %i[ index show ]

  def index
    @races = Race.order(:name)
  end

  def show
  end

  def new
    @race = Race.new
  end

  def edit
  end

  def create
    @race = Race.new(race_params)

    if @race.save
      redirect_to @race, notice: "Race '#{@race.name}' was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @race.update(race_params)
      redirect_to @race, notice: "Race '#{@race.name}' was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @race.destroy!
    redirect_to races_path, notice: "Race was successfully destroyed.", status: :see_other
  end

  private

  def set_race
    @race = Race.find(params.expect(:id))
  end

  def race_params
    params.expect(race: [
      :name, :key, :creature_type, :size, :base_speed,
      :favored_class, :level_adjustment, :bonus_languages, :description
    ])
  end
end
