# db/seeds/users.rb
puts "Seeding default DM and Player accounts..."

dm_user = User.find_or_initialize_by(email_address: "dm@heroes.local")
dm_user.update!(
  password: "password123",
  password_confirmation: "password123",
  role: "dm",
  username: "DungeonMaster"
)

player_user = User.find_or_initialize_by(email_address: "player@heroes.local")
player_user.update!(
  password: "password123",
  password_confirmation: "password123",
  role: "player",
  username: "PlayerDude420"
)

# Assign Phearon to the default Player account (leaving Avery, Feargus, and Roberts unclaimed to test claiming)
phearon = Character.find_by(name: "Phearon")
if phearon && phearon.user_id.nil?
  phearon.update!(user: player_user)
end

puts "Users seeded: #{User.count} (DM: #{dm_user.email_address}, Player: #{player_user.email_address})"
