class CreateNpcs < ActiveRecord::Migration[8.0]
  def change
    create_table :npcs do |t|
      t.references :character, null: false, foreign_key: true
      t.references :vehicle, null: true, foreign_key: true
      t.string :name, null: false
      t.string :role_name, null: false, default: "Able Seaman"
      t.string :category, default: "Sailors & Deckhands"
      t.string :race_class, default: "Human Commoner 1"
      t.string :assignment_status, default: "Aboard Ship"
      t.decimal :daily_wage_gp, precision: 8, scale: 2, default: 0.30
      t.string :skill_summary
      t.text :notes

      t.timestamps
    end
  end
end
