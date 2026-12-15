puts "Loading modular seed files..."


load Rails.root.join("db/seeds/slot_types.rb")
load Rails.root.join("db/seeds/items.rb")
load Rails.root.join("db/seeds/arm_items.rb")
load Rails.root.join("db/seeds/body_items.rb")
load Rails.root.join("db/seeds/face_items.rb")
load Rails.root.join("db/seeds/head_items.rb")
load Rails.root.join("db/seeds/shoulder_items.rb")
load Rails.root.join("db/seeds/torso_items.rb")
load Rails.root.join("db/seeds/weapons.rb")
load Rails.root.join("db/seeds/item_costs.rb")
load Rails.root.join("db/seeds/special_abilities.rb")
load Rails.root.join("db/seeds/characters.rb")
load Rails.root.join("db/seeds/feats.rb")
load Rails.root.join("db/seeds/phearon_items.rb")
load Rails.root.join("db/seeds/users.rb")
load Rails.root.join("db/seeds/vehicles.rb")
load Rails.root.join("db/seeds/srd_assets.rb")
load Rails.root.join("db/seeds/francis_fry.rb")


puts "All seeds completed!"
