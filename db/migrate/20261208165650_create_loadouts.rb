class CreateLoadouts < ActiveRecord::Migration[8.1]
  def change
    create_table :loadouts do |t|
      t.references :character, null: false, foreign_key: true
      t.string :name

      t.timestamps
    end
  end
end
