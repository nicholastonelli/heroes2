class CreateCharacterClasses < ActiveRecord::Migration[8.1]
  def change
    create_table :character_classes do |t|
      t.string  :name, null: false
      t.string  :key, null: false
      t.string  :category, default: "Base", null: false
      t.integer :hit_die, default: 8, null: false
      t.string  :bab_progression, default: "three_quarters", null: false
      t.string  :fort_progression, default: "poor", null: false
      t.string  :ref_progression, default: "poor", null: false
      t.string  :will_progression, default: "poor", null: false
      t.integer :skill_points_per_level, default: 2, null: false
      t.json    :class_skills, default: [], null: false
      t.json    :features, default: [], null: false
      t.string  :prerequisites
      t.text    :description

      t.timestamps
    end

    add_index :character_classes, :name, unique: true
    add_index :character_classes, :key, unique: true
  end
end
