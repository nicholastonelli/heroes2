class AddRaceAndAbilitiesToNpcs < ActiveRecord::Migration[8.1]
  def change
    add_reference :npcs, :race, null: true, foreign_key: true
    add_column :npcs, :strength, :integer, default: 10, null: false
    add_column :npcs, :dexterity, :integer, default: 10, null: false
    add_column :npcs, :constitution, :integer, default: 10, null: false
    add_column :npcs, :intelligence, :integer, default: 10, null: false
    add_column :npcs, :wisdom, :integer, default: 10, null: false
    add_column :npcs, :charisma, :integer, default: 10, null: false
    add_column :npcs, :skill_ranks, :json, default: {}, null: false
  end
end
