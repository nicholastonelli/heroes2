class CreateRaces < ActiveRecord::Migration[8.1]
  def change
    create_table :races do |t|
      t.string  :name, null: false
      t.string  :key, null: false
      t.string  :creature_type, default: "Humanoid", null: false
      t.string  :size, default: "Medium", null: false
      t.integer :base_speed, default: 30, null: false
      t.string  :favored_class, default: "Any", null: false
      t.integer :level_adjustment, default: 0, null: false
      t.json    :modifiers, default: [], null: false
      t.json    :languages, default: [], null: false
      t.string  :bonus_languages
      t.text    :description

      t.timestamps
    end

    add_index :races, :name, unique: true
    add_index :races, :key, unique: true
  end
end
