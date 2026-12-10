class MainPageController < ApplicationController
  def index
    @characters = Character.includes(:user, :character_items, :loadouts).order(:id)
    @my_characters = authenticated? ? @characters.select { |c| c.user_id == Current.user.id } : []
    @unclaimed_characters = @characters.select { |c| c.user_id.nil? }

    @items_count = Item.count
    @abilities_count = SpecialAbility.count
    @party_gold = @characters.sum(&:gold)
  end
end
