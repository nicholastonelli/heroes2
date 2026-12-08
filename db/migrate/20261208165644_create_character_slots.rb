class CreateCharacterSlots < ActiveRecord::Migration[8.1]
  def change
    create_table :character_slots do |t|
      t.references :character, null: false, foreign_key: true
      t.references :slot_type, null: false, foreign_key: true
      t.references :character_item, null: true, foreign_key: true, index: false

      t.timestamps
    end

    add_index :character_slots, [:character_id, :slot_type_id], unique: true
    add_index :character_slots, :character_item_id, unique: true, where: "character_item_id IS NOT NULL"
  end
end