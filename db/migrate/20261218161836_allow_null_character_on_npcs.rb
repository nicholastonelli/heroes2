class AllowNullCharacterOnNpcs < ActiveRecord::Migration[8.1]
  def change
    change_column_null :npcs, :character_id, true
  end
end
