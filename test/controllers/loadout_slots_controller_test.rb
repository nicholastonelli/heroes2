require "test_helper"

class LoadoutSlotsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @loadout_slot = loadout_slots(:one)
  end

  test "should get index" do
    get loadout_slots_url
    assert_response :success
  end

  test "should get new" do
    get new_loadout_slot_url
    assert_response :success
  end

  test "should create loadout_slot" do
    assert_difference("LoadoutSlot.count") do
      post loadout_slots_url, params: { loadout_slot: { character_item_id: @loadout_slot.character_item_id, loadout_id: @loadout_slot.loadout_id, slot_type_id: @loadout_slot.slot_type_id } }
    end

    assert_redirected_to loadout_slot_url(LoadoutSlot.last)
  end

  test "should show loadout_slot" do
    get loadout_slot_url(@loadout_slot)
    assert_response :success
  end

  test "should get edit" do
    get edit_loadout_slot_url(@loadout_slot)
    assert_response :success
  end

  test "should update loadout_slot" do
    patch loadout_slot_url(@loadout_slot), params: { loadout_slot: { character_item_id: @loadout_slot.character_item_id, loadout_id: @loadout_slot.loadout_id, slot_type_id: @loadout_slot.slot_type_id } }
    assert_redirected_to loadout_slot_url(@loadout_slot)
  end

  test "should destroy loadout_slot" do
    assert_difference("LoadoutSlot.count", -1) do
      delete loadout_slot_url(@loadout_slot)
    end

    assert_redirected_to loadout_slots_url
  end
end
