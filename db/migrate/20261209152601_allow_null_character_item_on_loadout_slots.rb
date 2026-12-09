class AllowNullCharacterItemOnLoadoutSlots < ActiveRecord::Migration[8.1]
  def change
    change_column_null :loadout_slots, :character_item_id, true
  end
end