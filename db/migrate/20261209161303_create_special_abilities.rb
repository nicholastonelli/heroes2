class CreateSpecialAbilities < ActiveRecord::Migration[8.1]
  def change
    create_table :special_abilities do |t|
      t.string :name, null: false
      t.string :category, default: "weapon", null: false # "weapon" or "armor"
      t.integer :bonus_equivalent, default: 1, null: false # e.g. +1 for Flaming, +2 for Flaming Burst
      t.text :description
      t.json :modifiers, default: [], null: false

      t.timestamps
    end
    add_index :special_abilities, :name, unique: true
  end
end