class UpdateCharacterFeatsUniqueIndex < ActiveRecord::Migration[8.1]
  def change
    remove_index :character_feats, name: "index_character_feats_on_character_id_and_feat_id"
    add_index :character_feats, [ :character_id, :feat_id, :notes ],
              unique: true,
              name: "index_character_feats_on_character_id_feat_id_and_notes"
  end
end
