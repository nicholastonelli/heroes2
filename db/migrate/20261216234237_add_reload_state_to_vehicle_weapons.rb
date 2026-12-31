class AddReloadStateToVehicleWeapons < ActiveRecord::Migration[8.0]
  def change
    add_column :vehicle_weapons, :reload_step_index, :integer, null: false, default: 0
    add_column :vehicle_weapons, :reload_step_rounds, :integer, null: false, default: 0
    add_column :vehicle_weapons, :assigned_crew_count, :integer, null: false, default: 1
  end
end
