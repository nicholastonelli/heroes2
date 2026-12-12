class CreateCharacterAssets < ActiveRecord::Migration[8.1]
  def change
    create_table :character_assets do |t|
      t.references :character, null: false, foreign_key: true
      t.string :name, null: false
      t.string :category, null: false, default: "Goods"
      t.integer :quantity, null: false, default: 1
      t.decimal :unit_value, precision: 10, scale: 2, null: false, default: 0.0
      t.text :notes

      t.timestamps
    end
  end
end
