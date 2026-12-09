class CreateCharacterItemSpecialAbilities < ActiveRecord::Migration[8.1]
  def change
    create_table :character_item_special_abilities do |t|
      t.references :character_item, null: false, foreign_key: true
      t.references :special_ability, null: false, foreign_key: true

      t.timestamps
    end

    add_index :character_item_special_abilities,
              [:character_item_id, :special_ability_id],
              unique: true,
              name: "idx_char_item_special_abilities_unique"
  end
end
