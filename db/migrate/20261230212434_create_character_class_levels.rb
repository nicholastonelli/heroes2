class CreateCharacterClassLevels < ActiveRecord::Migration[8.1]
  def change
    create_table :character_class_levels do |t|
      t.references :character, null: false, foreign_key: true
      t.references :character_class, null: false, foreign_key: true
      t.integer    :level, default: 1, null: false
      t.json       :choices, default: [], null: false
      t.string     :notes

      t.timestamps
    end

    add_index :character_class_levels, [ :character_id, :character_class_id ],
              unique: true,
              name: "index_char_class_levels_on_char_and_class"
  end
end
