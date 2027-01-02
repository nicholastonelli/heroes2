class AddSourceBookToCharacterClasses < ActiveRecord::Migration[8.1]
  def change
    add_column :character_classes, :source_book, :string, default: "Player's Handbook", null: false
    add_index :character_classes, :source_book
  end
end
