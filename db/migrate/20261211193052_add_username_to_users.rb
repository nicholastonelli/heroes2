class AddUsernameToUsers < ActiveRecord::Migration[8.1]
  def up
    add_column :users, :username, :string

    User.reset_column_information
    User.find_each do |user|
      base_name = user.email_address.split("@").first.gsub(/[^a-zA-Z0-9_]/, "_")
      user.update_columns(username: "#{base_name}_#{user.id}")
    end

    change_column_null :users, :username, false
    add_index :users, :username, unique: true
  end

  def down
    remove_index :users, :username
    remove_column :users, :username
  end
end
