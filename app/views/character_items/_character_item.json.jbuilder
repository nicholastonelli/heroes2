json.extract! character_item, :id, :character_id, :item_id, :custom_name, :quantity, :charges, :custom_modifiers, :notes, :created_at, :updated_at
json.url character_item_url(character_item, format: :json)
