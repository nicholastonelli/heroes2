class CreateFeats < ActiveRecord::Migration[8.1]
  def change
    create_table :feats do |t|
      t.string :name, null: false
      t.string :key # e.g., "twff", "itwff", "snpk", "dance" for Stimulus combat math
      t.string :category, default: "General", null: false
      t.string :prerequisites
      t.text :description
      t.json :modifiers, default: [], null: false

      t.timestamps
    end
    add_index :feats, :name, unique: true
  end
end
