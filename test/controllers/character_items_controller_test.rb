require "test_helper"

class CharacterItemsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @character_item = character_items(:one)
  end

  test "should get index" do
    get character_items_url
    assert_response :success
  end

  test "should get new" do
    get new_character_item_url
    assert_response :success
  end

  test "should create character_item" do
    assert_difference("CharacterItem.count") do
      post character_items_url, params: { character_item: { character_id: @character_item.character_id, charges: @character_item.charges, custom_modifiers: @character_item.custom_modifiers, custom_name: @character_item.custom_name, item_id: @character_item.item_id, notes: @character_item.notes, quantity: @character_item.quantity } }
    end

    assert_redirected_to character_item_url(CharacterItem.last)
  end

  test "should show character_item" do
    get character_item_url(@character_item)
    assert_response :success
  end

  test "should get edit" do
    get edit_character_item_url(@character_item)
    assert_response :success
  end

  test "should update character_item" do
    patch character_item_url(@character_item), params: { character_item: { character_id: @character_item.character_id, charges: @character_item.charges, custom_modifiers: @character_item.custom_modifiers, custom_name: @character_item.custom_name, item_id: @character_item.item_id, notes: @character_item.notes, quantity: @character_item.quantity } }
    assert_redirected_to character_item_url(@character_item)
  end

  test "should destroy character_item" do
    assert_difference("CharacterItem.count", -1) do
      delete character_item_url(@character_item)
    end

    assert_redirected_to character_items_url
  end
end
