class AddDamageTrackingToVehicles < ActiveRecord::Migration[8.0]
  def up
    add_column :vehicles, :hull_sections_current_hp, :json, default: [], null: false
    add_column :vehicles, :current_rigging_hp, :integer

    Vehicle.reset_column_information
    Vehicle.find_each do |v|
      v.update_columns(
        hull_sections_current_hp: Array.new(v.hull_sections.to_i, v.hull_section_hp.to_i),
        current_rigging_hp: v.rigging_hp.to_i
      )
    end
  end

  def down
    remove_column :vehicles, :hull_sections_current_hp
    remove_column :vehicles, :current_rigging_hp
  end
end
