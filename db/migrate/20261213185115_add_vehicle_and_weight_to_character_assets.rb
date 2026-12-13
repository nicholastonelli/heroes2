class AddVehicleAndWeightToCharacterAssets < ActiveRecord::Migration[8.0]
  def change
    add_reference :character_assets, :vehicle, null: true, foreign_key: true
    add_column :character_assets, :unit_weight_lbs, :decimal, precision: 10, scale: 2, default: 0.0
  end
end
