class CreateSlotTypes < ActiveRecord::Migration[8.1]
  def change
    create_table :slot_types do |t|
      t.string :name
      t.string :category

      t.timestamps
    end
    add_index :slot_types, :name, unique: true
  end
end
