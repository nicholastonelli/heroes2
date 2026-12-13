class CreateVehicleWeapons < ActiveRecord::Migration[8.0]
  def change
    create_table :vehicle_weapons do |t|
      t.references :vehicle, null: false, foreign_key: true
      t.string :name, null: false
      t.string :mount_type, null: false, default: "Light" # "Light" or "Heavy"
      t.string :damage, default: "3d8"
      t.string :critical, default: "19-20/x2"
      t.string :range_increment, default: "120 ft."
      t.integer :crew_required, default: 1
      t.integer :reload_actions, default: 2
      t.integer :current_hp, default: 50
      t.integer :max_hp, default: 50
      t.integer :hardness, default: 5
      t.integer :ammo_count, default: 20
      t.decimal :cost, precision: 10, scale: 2, default: 0.0
      t.text :notes

      t.timestamps
    end
  end
end
