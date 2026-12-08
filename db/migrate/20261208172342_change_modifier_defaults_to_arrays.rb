class ChangeModifierDefaultsToArrays < ActiveRecord::Migration[8.1]
  def change
    change_column_default :items, :base_modifiers, from: {}, to: []
    change_column_default :character_items, :custom_modifiers, from: {}, to: []
  end
end
