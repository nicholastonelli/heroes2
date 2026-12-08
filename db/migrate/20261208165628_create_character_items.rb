class CreateCharacterItems < ActiveRecord::Migration[8.1]
  def change
    create_table :character_items do |t|
      t.references :character, null: false, foreign_key: true
      t.references :item, null: false, foreign_key: true
      t.string :custom_name
      t.integer :quantity
      t.integer :charges
      t.json :custom_modifiers
      t.text :notes

      t.timestamps
    end
  end
end
