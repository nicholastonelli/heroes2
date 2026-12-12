class CreateVehicles < ActiveRecord::Migration[8.0]
  def change
    create_table :vehicles do |t|
      t.references :character, null: false, foreign_key: true
      t.string :name, null: false
      t.string :vehicle_type, default: "Ship" # e.g., "Ship", "Land Vehicle", "Airship"
      t.string :size, default: "Colossal"
      t.string :description

      # Handling & Movement
      t.integer :seaworthiness, default: 0
      t.integer :ship_handling, default: 0
      t.string :speed
      t.integer :overall_ac, default: 10

      # Hull & Rigging Stats
      t.integer :hull_sections, default: 1
      t.integer :hull_section_hp, default: 0
      t.integer :hull_section_ac, default: 10
      t.integer :hull_section_hardness, default: 5
      t.integer :rigging_hp, default: 0
      t.integer :rigging_ac, default: 10
      t.integer :rigging_hardness, default: 0

      # Armaments, Crew & Capacity
      t.integer :light_mounts, default: 0
      t.integer :heavy_mounts, default: 0
      t.string :space
      t.integer :current_complement, default: 0
      t.integer :max_capacity, default: 0
      t.integer :complement, default: 0
      t.integer :watch, default: 1
      t.integer :cargo, default: 0
      t.decimal :cost, precision: 12, scale: 2, default: 0.0
      t.text :notes

      t.timestamps
    end
  end
end
