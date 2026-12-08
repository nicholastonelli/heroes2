require "test_helper"

class CharacterSlotsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @character_slot = character_slots(:one)
  end

  test "should get index" do
    get character_slots_url
    assert_response :success
  end

  test "should get new" do
    get new_character_slot_url
    assert_response :success
  end

  test "should create character_slot" do
    assert_difference("CharacterSlot.count") do
      post character_slots_url, params: { character_slot: { character_id: @character_slot.character_id, character_item_id: @character_slot.character_item_id, slot_type_id: @character_slot.slot_type_id } }
    end

    assert_redirected_to character_slot_url(CharacterSlot.last)
  end

  test "should show character_slot" do
    get character_slot_url(@character_slot)
    assert_response :success
  end

  test "should get edit" do
    get edit_character_slot_url(@character_slot)
    assert_response :success
  end

  test "should update character_slot" do
    patch character_slot_url(@character_slot), params: { character_slot: { character_id: @character_slot.character_id, character_item_id: @character_slot.character_item_id, slot_type_id: @character_slot.slot_type_id } }
    assert_redirected_to character_slot_url(@character_slot)
  end

  test "should destroy character_slot" do
    assert_difference("CharacterSlot.count", -1) do
      delete character_slot_url(@character_slot)
    end

    assert_redirected_to character_slots_url
  end
end
