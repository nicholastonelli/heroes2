class AddHelmsmanToVehicles < ActiveRecord::Migration[8.1]
  def change
    add_reference :vehicles, :helmsman, null: true, foreign_key: { to_table: :npcs, on_delete: :nullify }
  end
end
