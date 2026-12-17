class AddVehicleWeaponToNpcs < ActiveRecord::Migration[8.0]
  def change
    add_reference :npcs, :vehicle_weapon, null: true, foreign_key: { on_delete: :nullify }
  end
end
