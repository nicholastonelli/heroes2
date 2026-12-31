class AddFacingToVehicleWeapons < ActiveRecord::Migration[7.1]
  def change
    add_column :vehicle_weapons, :facing, :string, default: "swivel", null: false
  end
end
