class CharactersController < ApplicationController
  before_action :set_character, only: %i[ show edit update destroy claim ]
  before_action :require_character_access!, only: %i[ edit update destroy ]
  before_action :authorize_character_owner!, only: %i[ edit update destroy ]

  # GET /characters or /characters.json
  def index
    @characters = Character.all
  end

  # GET /characters/1 or /characters/1.json
  def show
  end

  # GET /characters/new
  def new
    @character    = Character.new(
      strength: 10, dexterity: 10, constitution: 10,
      intelligence: 10, wisdom: 10, charisma: 10,
      level: 1, gold: 100
    )
    load_creator_catalogs
  end

  # GET /characters/1/edit
  def edit
  end

  # POST /characters or /characters.json
  def create
    @character = Character.new(character_params)
    @character.user = Current.user if @character.respond_to?(:user=) && defined?(Current) && Current.user
    @character.level = 1

    # Parse skill_ranks hash from wizard form
    raw_ranks = params.dig(:character, :skill_ranks)&.to_unsafe_h || {}
    @character.skill_ranks = raw_ranks.each_with_object({}) do |(k, v), acc|
      ranks = v.to_i
      acc[k.to_s] = ranks if ranks > 0
    end

    chosen_class = CharacterClass.find_by(id: params[:starting_class_id])

    ActiveRecord::Base.transaction do
      # Set 1st-level max Hit Die + Con modifier (min 1) if health wasn't manually overridden
      if chosen_class && @character.health.blank?
        racial_con = Array(@character.race&.modifiers).select { |m| m["stat"] == "constitution" }.sum { |m| m["value"].to_i }
        total_con  = @character.constitution.to_i + racial_con
        con_mod    = (total_con - 10) / 2
        @character.health = [ chosen_class.hit_die + con_mod, 1 ].max
      end

      @character.save!

      if chosen_class
        @character.character_class_levels.create!(
          character_class: chosen_class,
          level: 1,
          notes: "Starting class"
        )
      end

      # Ensure every SlotType exists on the new character
      SlotType.find_each do |st|
        @character.character_slots.find_or_create_by!(slot_type: st)
      end

      # Attach selected starting feats
      Array(params[:starting_feats]).each do |entry|
        feat_id = entry[:feat_id].presence
        next unless feat_id

        @character.character_feats.create!(
          feat_id: feat_id,
          notes: entry[:notes].presence
        )
      end
    end

    redirect_to @character, notice: "#{@character.name} has been created!"
  rescue ActiveRecord::RecordInvalid => e
    load_creator_catalogs
    flash.now[:alert] = e.record.errors.full_messages.to_sentence
    render :new, status: :unprocessable_entity
  end

  # PATCH/PUT /characters/1 or /characters/1.json
  def update
    respond_to do |format|
      if @character.update(character_params)
        format.turbo_stream do
          if character_params.keys == [ "gold" ]
            render turbo_stream: purse_update_streams
          elsif character_params.keys == [ "race_id" ]
            render turbo_stream: race_update_streams
          else
            redirect_to @character, notice: "Character was successfully updated."
          end
        end
        format.html { redirect_to @character, notice: "Character was successfully updated." }
        format.json { render :show, status: :ok, location: @character }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @character.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /characters/1 or /characters/1.json
  def destroy
    @character.destroy!

    respond_to do |format|
      format.html { redirect_to characters_path, status: :see_other, notice: "Character was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  def claim
    if @character.user_id.present?
      redirect_to character_path(@character), alert: "#{@character.name} is already claimed by another player."
    else
      @character.update!(user: Current.user)
      redirect_to character_path(@character), notice: "You have claimed #{@character.name}!"
    end
  end

  private

  def load_creator_catalogs
      @races        = Race.order(:name)
      @base_classes = CharacterClass.where(category: "Base").order(:name)
      @feats        = Feat.order(:category, :name)
  end

    # Use callbacks to share common setup or constraints between actions.
    def set_character
      @character = Character.find(params.expect(:id))
    end

    def race_update_streams
      [
        turbo_stream.replace(
          "character_race_selector",
          partial: "characters/race_selector",
          locals: { character: @character }
        ),
        turbo_stream.update(
          "character_card_section",
          partial: "characters/character_card",
          locals: { character: @character }
        ),
        turbo_stream.update(
          "encumbrance_section",
          partial: "characters/encumbrance",
          locals: { character: @character }
        )
      ]
    end

    def purse_update_streams
      [
        turbo_stream.action(
          :set_attribute,
          "character_sheet_root",
          "",
          attribute: "data-character-sheet-encumbrance-value",
          value: @character.encumbrance_penalties.to_json
        ),
        turbo_stream.update(
          "character_card_section",
          partial: "characters/character_card",
          locals: { character: @character }
        ),
        turbo_stream.update(
          "encumbrance_section",
          partial: "characters/encumbrance",
          locals: { character: @character }
        ),
        turbo_stream.update(
          "property_assets_body",
          partial: "characters/property_assets",
          locals: { character: @character }
        )
      ]
    end

    # Only allow a list of trusted parameters through.
    def character_params
      params.expect(character: [
        :name, :bab, :health, :level, :gold,
        :strength, :dexterity, :constitution, :intelligence, :wisdom, :charisma,
        :fortitude, :reflex, :will, :race_id,
        skill_ranks: {}
      ])
    end

    def authorize_character_owner!
    unless Current.user&.can_manage_character?(@character)
      redirect_to character_path(@character), alert: "You do not have permission to modify #{@character.name}."
    end
    end
end
