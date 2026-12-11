class ApplicationController < ActionController::Base
  include Authentication
  allow_browser versions: :modern

  helper_method :can_manage_character?, :can_edit_rulebook?

  private

  def can_manage_character?(character)
    authenticated? && Current.user.can_manage_character?(character)
  end

  def can_edit_rulebook?
    authenticated? && Current.user.can_edit_rulebook?
  end

  def require_dm!
    return if can_edit_rulebook?

    respond_to do |format|
      format.html { redirect_back fallback_location: root_path, alert: "Only Dungeon Masters can modify the global rulebook." }
      format.json { render json: { error: "Forbidden: DM role required" }, status: :forbidden }
    end
  end

  def require_character_access!(character = @character)
    return if can_manage_character?(character)

    respond_to do |format|
      format.html { redirect_to character_path(character), alert: "Only #{character.name}'s player or a DM can modify this character." }
      format.json { render json: { error: "Forbidden: Character owner or DM required" }, status: :forbidden }
    end
  end
end
