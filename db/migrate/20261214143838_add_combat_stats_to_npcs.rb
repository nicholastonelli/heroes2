class AddCombatStatsToNpcs < ActiveRecord::Migration[8.0]
  def up
    add_column :npcs, :current_hp, :integer, default: 6, null: false
    add_column :npcs, :max_hp, :integer, default: 6, null: false
    add_column :npcs, :armor_class, :integer, default: 12, null: false
    add_column :npcs, :attack_bonus, :string, default: "+1"
    add_column :npcs, :weapon_damage, :string, default: "1d6"
    add_column :npcs, :fort_save, :integer, default: 2, null: false
    add_column :npcs, :ref_save, :integer, default: 1, null: false
    add_column :npcs, :will_save, :integer, default: 0, null: false
    add_column :npcs, :speed, :string, default: "30 ft."

    Npc.reset_column_information
    Npc.update_all(current_hp: 6, max_hp: 6)
  end

  def down
    remove_column :npcs, :current_hp
    remove_column :npcs, :max_hp
    remove_column :npcs, :armor_class
    remove_column :npcs, :attack_bonus
    remove_column :npcs, :weapon_damage
    remove_column :npcs, :fort_save
    remove_column :npcs, :ref_save
    remove_column :npcs, :will_save
    remove_column :npcs, :speed
  end
end
