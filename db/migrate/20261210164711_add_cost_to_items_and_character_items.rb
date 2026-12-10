class AddCostToItemsAndCharacterItems < ActiveRecord::Migration[8.1]
  def change
    add_column :items, :cost, :decimal, precision: 10, scale: 2, default: 0, null: false
    add_column :character_items, :cost, :decimal, precision: 10, scale: 2
  end
end
