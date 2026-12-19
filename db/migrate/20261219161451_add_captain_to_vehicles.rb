class AddCaptainToVehicles < ActiveRecord::Migration[8.1]
  def change
    add_reference :vehicles, :captain, polymorphic: true, null: true
  end
end
