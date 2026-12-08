class CreateLoadoutSlots < ActiveRecord::Migration[8.1]
  def change
    create_table :loadout_slots do |t|
      t.references :loadout, null: false, foreign_key: true
      t.references :slot_type, null: false, foreign_key: true
      t.references :character_item, null: false, foreign_key: true

      t.timestamps
    end


    add_index :loadout_slots, [:loadout_id, :slot_type_id], unique: true
    add_index :loadout_slots, [:loadout_id, :character_item_id], unique: true, where: "character_item_id IS NOT NULL"
  end
end
