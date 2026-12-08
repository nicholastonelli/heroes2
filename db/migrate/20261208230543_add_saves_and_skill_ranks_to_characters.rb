class AddSavesAndSkillRanksToCharacters < ActiveRecord::Migration[8.1]
  def change
    add_column :characters, :fortitude, :integer, default: 0, null: false
    add_column :characters, :reflex, :integer, default: 0, null: false
    add_column :characters, :will, :integer, default: 0, null: false
    add_column :characters, :skill_ranks, :json, default: {}, null: false
  end
end
