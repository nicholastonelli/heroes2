class CreateItems < ActiveRecord::Migration[8.1]
  def change
    create_table :items do |t|
      t.string :name
      t.text :description
      t.string :slot_category
      t.json :base_modifiers, default: {}, null: false
      
      t.timestamps
    end
  end
end
