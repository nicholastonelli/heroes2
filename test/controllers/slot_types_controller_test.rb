require "test_helper"

class SlotTypesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @slot_type = slot_types(:one)
  end

  test "should get index" do
    get slot_types_url
    assert_response :success
  end

  test "should get new" do
    get new_slot_type_url
    assert_response :success
  end

  test "should create slot_type" do
    assert_difference("SlotType.count") do
      post slot_types_url, params: { slot_type: { category: @slot_type.category, name: @slot_type.name } }
    end

    assert_redirected_to slot_type_url(SlotType.last)
  end

  test "should show slot_type" do
    get slot_type_url(@slot_type)
    assert_response :success
  end

  test "should get edit" do
    get edit_slot_type_url(@slot_type)
    assert_response :success
  end

  test "should update slot_type" do
    patch slot_type_url(@slot_type), params: { slot_type: { category: @slot_type.category, name: @slot_type.name } }
    assert_redirected_to slot_type_url(@slot_type)
  end

  test "should destroy slot_type" do
    assert_difference("SlotType.count", -1) do
      delete slot_type_url(@slot_type)
    end

    assert_redirected_to slot_types_url
  end
end
