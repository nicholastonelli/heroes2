# db/seeds/character_classes.rb
puts "Seeding D&D 3.5e Character Classes by Sourcebook..."

module CharacterClassSeeder
  def self.seed_book(source_book, classes)
    puts "  -> #{source_book} (#{classes.size})..."
    classes.each do |attrs|
      cc = CharacterClass.find_or_initialize_by(key: attrs[:key])
      cc.update!(attrs.merge(source_book: source_book))
    end
  end
end

# Load Player's Handbook first if present, then all other sourcebook files alphabetically
phb_file = Rails.root.join("db/seeds/character_classes/players_handbook.rb")
load phb_file if File.exist?(phb_file)

Dir[Rails.root.join("db/seeds/character_classes/*.rb")].sort.each do |file|
  next if file == phb_file.to_s
  load file
end

puts "Total Character Classes seeded: #{CharacterClass.count}"
