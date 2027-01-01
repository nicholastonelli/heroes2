class AddSourceBookToRaces < ActiveRecord::Migration[8.1]
  def change
    add_column :races, :source_book, :string, default: "Player's Handbook", null: false
    add_index :races, :source_book
  end
end
