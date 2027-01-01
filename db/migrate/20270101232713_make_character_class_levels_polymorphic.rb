class MakeCharacterClassLevelsPolymorphic < ActiveRecord::Migration[8.1]
  def up
    add_reference :character_class_levels, :owner, polymorphic: true, index: true

    execute <<~SQL
      UPDATE character_class_levels
      SET owner_type = 'Character', owner_id = character_id
    SQL

    change_column_null :character_class_levels, :owner_type, false
    change_column_null :character_class_levels, :owner_id, false

    remove_index :character_class_levels, name: "index_char_class_levels_on_char_and_class"
    remove_foreign_key :character_class_levels, :characters
    remove_column :character_class_levels, :character_id

    add_index :character_class_levels,
              [ :owner_type, :owner_id, :character_class_id ],
              unique: true,
              name: "index_char_class_levels_on_owner_and_class"
  end

  def down
    add_reference :character_class_levels, :character, foreign_key: true

    execute <<~SQL
      UPDATE character_class_levels
      SET character_id = owner_id
      WHERE owner_type = 'Character'
    SQL

    remove_index :character_class_levels, name: "index_char_class_levels_on_owner_and_class"
    remove_reference :character_class_levels, :owner, polymorphic: true

    add_index :character_class_levels,
              [ :character_id, :character_class_id ],
              unique: true,
              name: "index_char_class_levels_on_char_and_class"
  end
end
