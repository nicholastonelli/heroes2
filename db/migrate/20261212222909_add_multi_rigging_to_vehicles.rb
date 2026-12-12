class AddMultiRiggingToVehicles < ActiveRecord::Migration[8.0]
  def up
    add_column :vehicles, :rigging_sections, :integer, default: 1, null: false
    add_column :vehicles, :rigging_sections_current_hp, :json, default: [], null: false

    Vehicle.reset_column_information
    Vehicle.find_each do |v|
      count = v.rigging_hp.to_i > 0 ? 1 : 0
      current_hp = v.current_rigging_hp.nil? ? v.rigging_hp.to_i : v.current_rigging_hp.to_i
      v.update_columns(
        rigging_sections: count,
        rigging_sections_current_hp: Array.new(count, current_hp)
      )
    end
  end

  def down
    remove_column :vehicles, :rigging_sections
    remove_column :vehicles, :rigging_sections_current_hp
  end
end
